From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-emoji-linux: init at 2.22.8.79-1
Date: Tue, 18 Apr 2023 12:27:18 +0000
Message-ID: <226690.rc1169959846@nixpkgs.nixlore.dev>
In-Reply-To: <226690.rc1169948427@nixpkgs.nixlore.dev>
References: <226690@nixpkgs.nixlore.dev> <226690.rc1169948427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226690#discussion_r1169959846
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/whatsapp-emoji/default.nix b/pkgs/data/fonts/whatsapp-emoji/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "dmlls";
> +    repo = pname;
> +    sha256 = "sha256-AYdyNZYskBNT3v2wl+M0BAYi5piwmrVIDfucSZ3nfTE=";
> +  };
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];

if i don't specify this it will try to write at $HOME

https://github.com/dmlls/whatsapp-emoji-linux/blob/8bfc015ad7085a2ef515f5e95147765a7d7d3767/Makefile#L29
