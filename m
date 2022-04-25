From: "lobre" <lobre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update browserpass from 3.0.6 to 3.0.10
Date: Mon, 25 Apr 2022 09:23:17 +0000
Message-ID: <170128.rc857426929@nixpkgs.nixlore.dev>
In-Reply-To: <170128.rc857178544@nixpkgs.nixlore.dev>
References: <170128@nixpkgs.nixlore.dev> <170128.rc857178544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170128#discussion_r857426929
X-GitHub-Login: lobre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
> @@ -1,18 +1,20 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  vendorSha256 = "1wcbn0ip596f2dp68y6jmxgv20l0dgrcxg5cwclkawigj05416zj";
> +  vendorSha256 = "gWXcYyIp86b/Pn6vj7qBj/VZS9rTr4weVw0YWmg+36c=";
> +
> +  CGO_ENABLED = 0;

I have just pushed to remove that.
