From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stone: init at 2.4
Date: Wed, 06 Sep 2023 16:58:41 +0000
Message-ID: <242169.rc1317582684@nixpkgs.nixlore.dev>
In-Reply-To: <242169.rc1317522478@nixpkgs.nixlore.dev>
References: <242169@nixpkgs.nixlore.dev> <242169.rc1317522478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242169#discussion_r1317582684
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stone/default.nix b/pkgs/servers/stone/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  buildInputs = [ openssl ];
> +
> +  makeFlags = [ "linux-ssl" ];
> +
> +  installPhase = ''
> +    install -Dm755 stone -t $out/bin

oops, I should have caught that.  thanks!
