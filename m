From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: 1.3.1 -> 1.4.0
Date: Mon, 12 Apr 2021 07:38:19 +0000
Message-ID: <119114.rc611394389@nixpkgs.nixlore.dev>
In-Reply-To: <119114.rc611198259@nixpkgs.nixlore.dev>
References: <119114@nixpkgs.nixlore.dev> <119114.rc611198259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119114#discussion_r611394389
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -12,10 +12,10 @@
> [...]
>  let
>    # Run `eval $(nix-build -A lorri.updater)` after updating the revision!
> -  version = "1.3.1";
> -  gitRev = "df83b9b175fecc8ec8b02096c5cfe2db3d00b92e";
> -  sha256 = "1df6p0b482vhymw3z7gimc441jr7aix9lhdbcm5wjvw9f276016f";
> -  cargoSha256 = "1f9b2h3zakw7qmlnc4rqhxnw80sl5h4mj8cghr82iacxwqz499ql";
> +  version = "1.4.0";
> +  gitRev = "fee4ffac9ee16fc921d413789cc059b043f2db3d";

`lorri` doesn't currently build and upgrading fixes that. Since this is mostly a stylistic issue, I think we can ignore it for now in preference of fixing the build.
