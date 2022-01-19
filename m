From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: init at 20220107
Date: Wed, 19 Jan 2022 18:37:59 +0000
Message-ID: <150763.rc788036501@nixpkgs.nixlore.dev>
In-Reply-To: <150763.rc786835930@nixpkgs.nixlore.dev>
References: <150763@nixpkgs.nixlore.dev> <150763.rc786835930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150763#discussion_r788036501
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "bepaald";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sB8/xQgSORtwupcwSejKUhHoz04exdYS0ymefw9wXDQ=";
> +  };
> +
> +  # Remove when Apple SDK is >= 10.13
> +  patches = lib.optional (stdenv.system == "x86_64-darwin") ./apple-sdk-missing-utimensat.patch;

I'll do my best to keep and eye on it, and remove the patch once #101229 lands.
