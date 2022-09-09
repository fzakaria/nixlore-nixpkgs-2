From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 0.1.6 -> 0.1.11
Date: Fri, 09 Sep 2022 23:11:53 +0000
Message-ID: <190479.rc967534044@nixpkgs.nixlore.dev>
In-Reply-To: <190479.patch.8fef18c4b7ea@nixpkgs.nixlore.dev>
References: <190479@nixpkgs.nixlore.dev> <190479.patch.8fef18c4b7ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190479#discussion_r967534044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -51,8 +54,10 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    meta = with lib; {
>      homepage = "https://bun.sh";
> -    changelog = "https://github.com/Jarred-Sumner/bun/releases/tag/bun-v${version}";
> -    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
> +    changelog =
> +      "https://github.com/Jarred-Sumner/bun/releases/tag/bun-v${version}";
> +    description =
> +      "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";

... and this
