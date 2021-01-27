From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: 4.0.1 -> 4.1.0
Date: Wed, 27 Jan 2021 14:19:28 +0000
Message-ID: <110933.rc565344383@nixpkgs.nixlore.dev>
In-Reply-To: <110933.rc565331266@nixpkgs.nixlore.dev>
References: <110933@nixpkgs.nixlore.dev> <110933.rc565331266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110933#discussion_r565344383
X-GitHub-Login: marsam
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

oh, it's licensed with MIT.
