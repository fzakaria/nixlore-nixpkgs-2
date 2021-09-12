From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 13:10:46 +0000
Message-ID: <126289.rc706835990@nixpkgs.nixlore.dev>
In-Reply-To: <126289.patch.8f76a6eefcfa@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.patch.8f76a6eefcfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r706835990
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opensmtpd.nix b/nixos/modules/services/mail/opensmtpd.nix
> @@ -103,7 +103,9 @@ in {
>      };
>  
>      security.wrappers.smtpctl = {
> +      owner = "nobody";

cc @obadz @Ekleog what owner should /run/wrappers/bin/smtpctl have?
