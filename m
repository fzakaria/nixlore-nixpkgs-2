From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godns: init at 2.5
Date: Wed, 17 Nov 2021 00:54:36 +0000
Message-ID: <140827.rc750801090@nixpkgs.nixlore.dev>
In-Reply-To: <140827.rc724461914@nixpkgs.nixlore.dev>
References: <140827@nixpkgs.nixlore.dev> <140827.rc724461914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140827#discussion_r750801090
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/godns/default.nix b/pkgs/tools/networking/godns/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-FZLDaMrPEyoTGFmGBlpqPWsMuobqwkBaot5qjcRJe9w=";
> +
> +  # Some tests require internet access, broken in sandbox
> +  doCheck = false;
> +
> +  ldflags = [ "-X main.Version=${version}" ];

> It would be great if you would do that.

Sorry, I forgot to update the status here. I have resolved this in <https://github.com/NixOS/nixpkgs/pull/145165>, and it has been merged into master. Thank you!
