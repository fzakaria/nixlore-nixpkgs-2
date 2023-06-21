From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pcscd: suggest yubikey-personalization, fix restartTriggers
Date: Wed, 21 Jun 2023 12:20:00 +0000
Message-ID: <238474.rc1236908816@nixpkgs.nixlore.dev>
In-Reply-To: <238474.rc1235540332@nixpkgs.nixlore.dev>
References: <238474@nixpkgs.nixlore.dev> <238474.rc1235540332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238474#discussion_r1236908816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -16,17 +16,14 @@ let
>  
>  in
>  {
> -
> -  ###### interface

> Could you explain why you delete these two comments?

They are from the past. No new modules have them and they don't add any value.
