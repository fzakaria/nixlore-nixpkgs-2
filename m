From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Mon, 31 May 2021 20:32:22 +0000
Message-ID: <124992.rc642667563@nixpkgs.nixlore.dev>
In-Reply-To: <124992.patch.c57b309d32d7@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev> <124992.patch.c57b309d32d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#discussion_r642667563
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -760,6 +760,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) ({
>      # channel and NixOS images.
>    };
>  
> +  unicode-dfs-2015 = spdx {

Not sure if adding this here is worth it but given that `unicode-dfs-2016` is already there it might make sense.
Edit: Shouldn't hurt, I guess.
