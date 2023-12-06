From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.simpleOptions: new function to simplify options declaration
Date: Wed, 06 Dec 2023 05:51:51 +0000
Message-ID: <234990.rc1416702946@nixpkgs.nixlore.dev>
In-Reply-To: <234990.rc1212145355@nixpkgs.nixlore.dev>
References: <234990@nixpkgs.nixlore.dev> <234990.rc1212145355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990#discussion_r1416702946
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/simple-options.nix b/lib/simple-options.nix
> @@ -0,0 +1,89 @@
> [...]
> +  listAttr ? "listOf",
> +  subMAttr ? "options",
> +  typeAttr ? "type",
> +  debug    ? false,
> +  ...
> +}:
> +module:
> +let

Related meme.

![image](https://github.com/NixOS/nixpkgs/assets/863299/53e82e8a-2142-46da-a143-68bcca51e2e1)
