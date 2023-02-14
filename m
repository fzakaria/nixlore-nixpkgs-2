From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime-lite : 20.1.1.720 -> 22.1std.0.915
Date: Tue, 14 Feb 2023 13:16:41 +0000
Message-ID: <204401.rc1105810740@nixpkgs.nixlore.dev>
In-Reply-To: <204401.patch.232eb4cef382@nixpkgs.nixlore.dev>
References: <204401@nixpkgs.nixlore.dev> <204401.patch.232eb4cef382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204401#discussion_r1105810740
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -22,6 +22,8 @@ in buildFHSUserEnv rec {
>      xorg.libICE
>      xorg.libSM
>      zlib
> +    dbus
> +    libxcrypt

libxcrypt is already there in master branch. Does this PR need a rebase, perhaps? (And update the commit message.)
