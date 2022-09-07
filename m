From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rls: remove
Date: Wed, 07 Sep 2022 18:29:25 +0000
Message-ID: <190028.rc965154592@nixpkgs.nixlore.dev>
In-Reply-To: <190028.rc964714308@nixpkgs.nixlore.dev>
References: <190028@nixpkgs.nixlore.dev> <190028.rc964714308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190028#discussion_r965154592
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1243,6 +1243,7 @@ mapAliases ({
>    rimshot = throw "rimshot has been removed, because it is broken and no longer maintained upstream"; # Added 2022-01-15
>    ring-daemon = jami-daemon; # Added 2021-10-26
>    rkt = throw "rkt was archived by upstream"; # Added 2020-05-16
> +  rls = throw "rls was discontinued upstream, use rust-analyzer instead"; # Added 2020-09-06

oops, fixed, thanks
