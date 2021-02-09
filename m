From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp-to-telegram: init at 2f1167e
Date: Tue, 09 Feb 2021 14:35:16 +0000
Message-ID: <98933.rc572934719@nixpkgs.nixlore.dev>
In-Reply-To: <98933.rc572467675@nixpkgs.nixlore.dev>
References: <98933@nixpkgs.nixlore.dev> <98933.rc572467675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98933#discussion_r572934719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16739,6 +16739,8 @@ in
>  
>    rspamd = callPackage ../servers/mail/rspamd { };
>  
> +  smtp-to-telegram = callPackage ../servers/mail/smtp-to-telegram { };

If all packages would be added to the end of the file we would have a lot of merge conflicts. The file has categories separated by comments. You find a fitting one and sort the package their alphabetically.
