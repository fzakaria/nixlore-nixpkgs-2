From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Sun, 04 Sep 2022 12:57:04 +0000
Message-ID: <189718.rc962309817@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc962305160@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc962305160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r962309817
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -10,6 +10,7 @@
>  , polkit
>  , systemdMinimal
>  , IOKit
> +, polkitSupport ? true

Actually polkit and dbus should be portable: the package meta says `platforms.unix`.
