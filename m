From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chromium: cross compilation support
Date: Mon, 01 May 2023 14:26:21 +0000
Message-ID: <229265.rc1181611420@nixpkgs.nixlore.dev>
In-Reply-To: <229265@nixpkgs.nixlore.dev>
References: <229265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229265#discussion_r1181611420
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
> @@ -66,5 +66,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ aske ];
>      platforms = platforms.all;
> +    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);

cross fix in https://github.com/NixOS/nixpkgs/pull/229302
