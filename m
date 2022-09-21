From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Wed, 21 Sep 2022 08:20:06 +0000
Message-ID: <189718.rc976191282@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc962305160@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc962305160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r976191282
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

> Do people really use dbus on Darwin?

No idea, but if it (supposedly) works why not? Also, there's BSD too.
