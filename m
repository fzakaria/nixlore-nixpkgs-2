From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultralist: rename from todolist, update
Date: Wed, 16 Dec 2020 10:14:32 +0000
Message-ID: <100447.rc544174956@nixpkgs.nixlore.dev>
In-Reply-To: <100447.rc530619236@nixpkgs.nixlore.dev>
References: <100447@nixpkgs.nixlore.dev> <100447.rc530619236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100447#discussion_r544174956
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -738,6 +738,9 @@ mapAliases ({
>  
>    gcc-snapshot = throw "Marked as broken for >2 years, additionally this 'snapshot' pointed to a fairly old one from gcc7.";
>  
> +  # added 2020-10-13
> +  todolist = ultralist;

Done
