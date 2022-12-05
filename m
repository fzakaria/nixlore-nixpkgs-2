From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mastodon: seperate localDomain from hosting and add webDomain cfg
Date: Mon, 05 Dec 2022 18:14:46 +0000
Message-ID: <200682.rc1039925339@nixpkgs.nixlore.dev>
In-Reply-To: <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev> <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682#discussion_r1039925339
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -212,9 +213,30 @@ in {
>        };
>  
>        localDomain = lib.mkOption {
> -        description = lib.mdDoc "The domain serving your Mastodon instance.";
> +        description = lib.mdDoc ''

After reading both documentation strings, it is still not clear to me from first glance what is what.

I think the main problem I had comes from both first sentences being very similar. How about "The domain that is going to show up in usernames" and "The domain serving the Mastodon web interface." as first sentences?
