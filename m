From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Tue, 27 Apr 2021 07:17:03 +0000
Message-ID: <120802.rc620930104@nixpkgs.nixlore.dev>
In-Reply-To: <120802.patch.5495d6d2b2a4@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.patch.5495d6d2b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r620930104
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
> @@ -54,14 +54,16 @@ mkDerivation rec {
>    ];
>  
>    installPhase = ''
> +    runHook postInstall

```suggestion
    runHook preInstall
```
