From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Wed, 21 Sep 2022 01:20:34 +0000
Message-ID: <189718.rc975943833@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc962305160@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc962305160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r975943833
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -10,6 +10,7 @@
>  , polkit
>  , systemdMinimal
>  , IOKit
> +, polkitSupport ? true

> Actually polkit and dbus should be portable: the package meta says `platforms.unix`.

Do people really use dbus on Darwin?

(sorry if this is a stupid question; I got rid of my last Mac ~5 years ago)
