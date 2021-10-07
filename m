From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godns: init at 2.5
Date: Thu, 07 Oct 2021 20:44:46 +0000
Message-ID: <140827.rc724520413@nixpkgs.nixlore.dev>
In-Reply-To: <140827.rc724461914@nixpkgs.nixlore.dev>
References: <140827@nixpkgs.nixlore.dev> <140827.rc724461914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140827#discussion_r724520413
X-GitHub-Login: SuperSandro2000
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

good question I don't know. @zowoq can you answer that?
