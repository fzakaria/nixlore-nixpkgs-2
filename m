From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.systembridge: init at 1.1.1
Date: Tue, 13 Apr 2021 23:10:14 +0000
Message-ID: <118937.rc612831717@nixpkgs.nixlore.dev>
In-Reply-To: <118937.patch.a8aa77b5dbde@nixpkgs.nixlore.dev>
References: <118937@nixpkgs.nixlore.dev> <118937.patch.a8aa77b5dbde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118937#discussion_r612831717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/systembridge/default.nix b/pkgs/development/python-modules/systembridge/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  patches = [
> +    # https://github.com/timmo001/system-bridge-connector-py/pull/6
> +    (fetchpatch {
> +      name = "fix-module-not-found.patch";
> +      url = "https://github.com/timmo001/system-bridge-connector-py/commit/342f3033aaf847345eb3b62f00358b53d078c1b4.patch";
> +      sha256 = "1jba1dkazm3qnj720cv6xspr3rrpcpvblbvv53n68brkxgg8b1gs";
> +    })
> +  ];

If you update to 1.1.1 we can remove the patch.
