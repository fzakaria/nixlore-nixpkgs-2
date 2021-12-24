From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: Add a persistent option
Date: Fri, 24 Dec 2021 14:39:41 +0000
Message-ID: <123434.rc775031104@nixpkgs.nixlore.dev>
In-Reply-To: <123434.patch.4287db9bdfa7@nixpkgs.nixlore.dev>
References: <123434@nixpkgs.nixlore.dev> <123434.patch.4287db9bdfa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123434#discussion_r775031104
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -98,6 +98,13 @@ let
>        inherit (cfg) startAt;
>      };
>  
> +    mkBackupTimers = name: cfg:
> +      nameValuePair "borgbackup-job-${name}" {

adding a description would be nice as well
