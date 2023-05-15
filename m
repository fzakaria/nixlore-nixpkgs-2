From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add persistent default for timer unit
Date: Mon, 15 May 2023 13:19:05 +0000
Message-ID: <232007.rc1193826447@nixpkgs.nixlore.dev>
In-Reply-To: <232007.rc1193806936@nixpkgs.nixlore.dev>
References: <232007@nixpkgs.nixlore.dev> <232007.rc1193806936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232007#discussion_r1193826447
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -152,6 +152,7 @@ in
>            example = {
>              OnCalendar = "00:05";
>              RandomizedDelaySec = "5h";
> +            Persistent = true;

Okay pushed the change that makes the timer unit persistent by default, also renamed the commit :D
