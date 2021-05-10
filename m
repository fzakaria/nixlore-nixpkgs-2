From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayst: unstable-2020-10-12 -> unstable-2021-04-05
Date: Mon, 10 May 2021 17:46:12 +0000
Message-ID: <122098.rc629553473@nixpkgs.nixlore.dev>
In-Reply-To: <122098.rc628787630@nixpkgs.nixlore.dev>
References: <122098@nixpkgs.nixlore.dev> <122098.rc628787630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122098#discussion_r629553473
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wayst/default.nix b/pkgs/applications/terminal-emulators/wayst/default.nix
> @@ -83,6 +83,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A simple terminal emulator";
> +    mainProgram = "wayst";

It's an issue with `builtins.parseDrvName` and the version format used for unstable releases.
