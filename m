From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jiten: init at 1.0.0
Date: Fri, 05 Feb 2021 14:22:35 +0000
Message-ID: <110900.rc571000761@nixpkgs.nixlore.dev>
In-Reply-To: <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
References: <110900@nixpkgs.nixlore.dev> <110900.patch.e2066ea46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110900#discussion_r571000761
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jiten/default.nix b/pkgs/applications/misc/jiten/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    repo = "jiten";
> +    rev = "v${version}";
> +    sha256 = "0l690lfj5rlh9y6aqysh1sgwh13f2yq0vsdq4dimxxpjqixfk20x";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ pcre sqlite ];
> +  propagatedBuildInputs = with python3Packages; [ click flask python3 rlwrap ];

```suggestion
  propagatedBuildInputs = with python3Packages; [ click flask rlwrap ];
```
