From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: init at 3.0.7
Date: Mon, 15 Aug 2022 20:43:45 +0000
Message-ID: <185749.rc946109294@nixpkgs.nixlore.dev>
In-Reply-To: <185749.rc946090322@nixpkgs.nixlore.dev>
References: <185749@nixpkgs.nixlore.dev> <185749.rc946090322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185749#discussion_r946109294
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -0,0 +1,130 @@
> [...]
> +      url = "${base}/v${version}/ArmCord_${version}_amd64.deb";
> +      sha256 = x86_64-linux-sha256;
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "${base}/v${version}/ArmCord_${version}_arm64.deb";
> +      sha256 = aarch64-linux-sha256;
> +    };
> +  }.${system};

Done. For some reason it was giving me trouble (and was removed because of the platforms bit) before, but now works fine.
