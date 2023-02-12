From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugdom,nanosaur,nanosaur2,otto-matic: add desktop files
Date: Sun, 12 Feb 2023 05:10:44 +0000
Message-ID: <215525.rc1103736482@nixpkgs.nixlore.dev>
In-Reply-To: <215525.patch.11683f2c20c0@nixpkgs.nixlore.dev>
References: <215525@nixpkgs.nixlore.dev> <215525.patch.11683f2c20c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215525#discussion_r1103736482
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bugdom/default.nix b/pkgs/games/bugdom/default.nix
> @@ -51,6 +51,9 @@ stdenv.mkDerivation rec {
>      mv Data $out/share/bugdom
>      install -Dm755 {.,$out/bin}/Bugdom
>      wrapProgram $out/bin/Bugdom --run "cd $out/share/bugdom"
> +    mkdir -p $out/share/applications

`install` automatically creates the leading directory.
