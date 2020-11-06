From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nestedtext: init at 1.2
Date: Fri, 06 Nov 2020 03:25:33 +0000
Message-ID: <101109.rc518502284@nixpkgs.nixlore.dev>
In-Reply-To: <101109.patch.050aad187bc9@nixpkgs.nixlore.dev>
References: <101109@nixpkgs.nixlore.dev> <101109.patch.050aad187bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101109#discussion_r518502284
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inform/default.nix b/pkgs/development/python-modules/inform/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  propagatedBuildInputs = [ arrow six ];
> +
> +  checkInputs = [ pytest hypothesis ];
> +  checkPhase = "./test.doctests.py && ./test.inform.py && pytest";
> +
> +  meta = with lib; {
> +    description = "Print & logging utilities";

```suggestion
    description = "Print and logging utilities";
```

No need for fancy characters.
