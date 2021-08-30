From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 30 Aug 2021 10:53:09 +0000
Message-ID: <136101.rc698388002@nixpkgs.nixlore.dev>
In-Reply-To: <136101.rc698355975@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.rc698355975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r698388002
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
> @@ -0,0 +1,273 @@
> [...]
> +    url =
> +      "https://github.com/onivim/oni2/blob/master/Outrun-Labs-EULA-v1.1.md";
> +    free = false;
> +  };
> +  version = "0.5.7";
> +  rev = "v0.5.7";
> +  sha256 = "NlN0Ntdwtx5XLjd1ltUzv/bjmJQR5eyRqtmicppP6YU=";
> +  fetchDepsSha256 = "k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=";

That's odd. I did recheck — I always get hash `k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=`. Didn't expect `install` operation to be not-deterministic... Can you please send me your realization of `oni2-fetch-deps` so I can make a comparison and understand the source of the problem?

And yeah, what is your OS?
