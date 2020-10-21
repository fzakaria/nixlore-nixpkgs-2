From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nestedtext: init at 1.2
Date: Wed, 21 Oct 2020 12:19:25 +0000
Message-ID: <101109.rc509229997@nixpkgs.nixlore.dev>
In-Reply-To: <101109.patch.1120f899daee@nixpkgs.nixlore.dev>
References: <101109@nixpkgs.nixlore.dev> <101109.patch.1120f899daee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101109#discussion_r509229997
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nestedtext/default.nix b/pkgs/development/python-modules/nestedtext/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "18q7zdzpx2ixka69hgmbw072bw7q5m4wyfplbznjmk8zk3vr3spd";
> +  };
> +
> +  propagatedBuildInputs = [ inform ];
> +
> +  meta = with lib; {
> +    description = "A human friendly data format";
> +    homepage = "https://nestedtext.org";

Can I make a suggestion: What about including the first paragraph of documentation as a `longDescription`? It can be useful for a more curious person.

```
................................................................................
NestedText is a file format for holding data that is to be entered, edited, or viewed 
by people. It allows data to be organized into a nested collection of dictionaries, lists,
and strings. In this way it is similar to JSON, YAML and TOML, but without the complexity 
and risk of YAML and without the syntactic clutter of JSON and TOML. NestedText is both 
simple and natural. Only a small number of concepts and rules must be kept in mind when 
creating it. It is easily created, modified, or viewed with a text editor and easily understood 
and used by both programmers and non-programmers.
```

(Obviously, adjust it on the 80-char limit.)
