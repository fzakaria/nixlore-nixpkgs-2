From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartd: add option for notifiction email sender
Date: Wed, 24 Jun 2020 19:03:54 +0000
Message-ID: <91432.rc445108664@nixpkgs.nixlore.dev>
In-Reply-To: <91432.patch.e38c10eca79d@nixpkgs.nixlore.dev>
References: <91432@nixpkgs.nixlore.dev> <91432.patch.e38c10eca79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91432#discussion_r445108664
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -129,6 +129,12 @@ in
>              description = "Whenever to send e-mail notifications.";
>            };
>  
> +          sender = mkOption {
> +            default = "root";

Add an `example = robots@domain.tld`.
