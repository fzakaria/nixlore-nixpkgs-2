From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 05 Jan 2023 15:14:15 +0000
Message-ID: <207115.rc1062584987@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1062566308@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1062566308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1062584987
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  # for now. Need a newer Rhino version.
> +  #buildFlags = [ "client" "server" ]
> +
> +  configureFlags = [
> +   "--with-systemdsystemunitdir=$out/lib/systemd/system"
> +   "--with-ipaplatform=nixos"
> +   "--disable-server"
> +  ];

Sure. Sorry about that. Will apply
