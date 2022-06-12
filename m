From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cassandra: Convert option docs to markdown
Date: Sun, 12 Jun 2022 10:08:06 +0000
Message-ID: <177379.rc895147389@nixpkgs.nixlore.dev>
In-Reply-To: <177379.patch.fe11145ec9a7@nixpkgs.nixlore.dev>
References: <177379@nixpkgs.nixlore.dev> <177379.patch.fe11145ec9a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177379#discussion_r895147389
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cassandra.nix b/nixos/modules/services/databases/cassandra.nix
> @@ -139,46 +140,46 @@ in
> [...]
> -        Thing _if_ the node is properly configured (hostname, name
> +        `InetAddress.getLocalHost()`. This will always do the "Right
> +        Thing" _if_ the node is properly configured (hostname, name
>          resolution, etc), and the Right Thing is to use the address
>          associated with the hostname (it might not be).
>  
> -        Setting listen_address to 0.0.0.0 is always wrong.
> +        Setting {option}`listenAddress` to `0.0.0.0` is always wrong.

completely unrelated to this change: it would be cool if we could, at some point in the future, use this for auto-linking options in the html manual. don't think that's feasible even in the current docbook state, but it would be nice to have :)
