From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp-to-telegram: init at 2f1167e
Date: Tue, 09 Feb 2021 15:00:55 +0000
Message-ID: <98933.rc572958616@nixpkgs.nixlore.dev>
In-Reply-To: <98933.rc572467675@nixpkgs.nixlore.dev>
References: <98933@nixpkgs.nixlore.dev> <98933.rc572467675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98933#discussion_r572958616
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16739,6 +16739,8 @@ in
>  
>    rspamd = callPackage ../servers/mail/rspamd { };
>  
> +  smtp-to-telegram = callPackage ../servers/mail/smtp-to-telegram { };

Hmm, then as far as I understand it, it's alright, isn't it? It's inside the `### SERVERS` category ( ✅ ), right after `rspamd` (✅ ).
