From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_structorizer:_3.32-11_=E2=86=92_3.32-12?=
Date: Sat, 30 Sep 2023 12:31:56 +0000
Message-ID: <258160.rc1341954483@nixpkgs.nixlore.dev>
In-Reply-To: <258160.patch.c4c40cea8a39@nixpkgs.nixlore.dev>
References: <258160@nixpkgs.nixlore.dev> <258160.patch.c4c40cea8a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258160#discussion_r1341954483
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
> @@ -94,6 +95,8 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = with lib; {

Add `mainProgram = "structorizer";`
