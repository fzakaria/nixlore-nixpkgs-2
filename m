From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayst: unstable-2020-10-12 -> unstable-2021-04-05
Date: Sat, 08 May 2021 19:31:49 +0000
Message-ID: <122098.rc628787630@nixpkgs.nixlore.dev>
In-Reply-To: <122098.patch.3d264a88d111@nixpkgs.nixlore.dev>
References: <122098@nixpkgs.nixlore.dev> <122098.patch.3d264a88d111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122098#discussion_r628787630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wayst/default.nix b/pkgs/applications/terminal-emulators/wayst/default.nix
> @@ -83,6 +83,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A simple terminal emulator";
> +    mainProgram = "wayst";

```suggestion
```

thats the default.
