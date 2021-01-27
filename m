From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: 4.0.1 -> 4.1.0
Date: Wed, 27 Jan 2021 14:02:39 +0000
Message-ID: <110933.rc565331266@nixpkgs.nixlore.dev>
In-Reply-To: <110933.patch.cdd111b5259b@nixpkgs.nixlore.dev>
References: <110933@nixpkgs.nixlore.dev> <110933.patch.cdd111b5259b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110933#discussion_r565331266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
> @@ -21,6 +21,7 @@ buildGoModule rec {
>    meta = with lib; {
>      description = "A terminal based graphical activity monitor inspired by gtop and vtop";
>      homepage = "https://github.com/xxxserxxx/gotop";
> +    changelog = "https://github.com/xxxserxxx/gotop/blob/v${version}/CHANGELOG.md";
>      license = licenses.agpl3;

agpl3Plus or apgl3Only?
