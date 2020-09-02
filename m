From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Electron updates
Date: Wed, 02 Sep 2020 04:54:18 +0000
Message-ID: <96871.rc481689411@nixpkgs.nixlore.dev>
In-Reply-To: <96871.rc481332960@nixpkgs.nixlore.dev>
References: <96871@nixpkgs.nixlore.dev> <96871.rc481332960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96871#discussion_r481689411
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/1password-gui/default.nix b/pkgs/tools/security/1password-gui/default.nix
> @@ -2,10 +2,15 @@
>  , fetchurl
>  , appimageTools
>  , makeWrapper
> -, electron
> +, electron_9

As I said, only a weak objection. I agree that it is probably different than e.g. the JDK where usually any newer version that supports the bytecode level works.
