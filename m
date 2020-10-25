From: "NeoTheFox" <NeoTheFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] implement fscrypt for PAM
Date: Sun, 25 Oct 2020 09:18:19 +0000
Message-ID: <101604.rc511569870@nixpkgs.nixlore.dev>
In-Reply-To: <101604.rc511528968@nixpkgs.nixlore.dev>
References: <101604@nixpkgs.nixlore.dev> <101604.rc511528968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101604#discussion_r511569870
X-GitHub-Login: NeoTheFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -841,6 +872,7 @@ in
>          vlock = {};
>          xlock = {};
>          xscreensaver = {};
> +	fscrypt = {};

I removed all tabs
