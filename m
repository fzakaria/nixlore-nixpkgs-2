From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goss: init at 0.3.16
Date: Wed, 05 May 2021 09:40:41 +0000
Message-ID: <121497.rc626420448@nixpkgs.nixlore.dev>
In-Reply-To: <121497.rc626394899@nixpkgs.nixlore.dev>
References: <121497@nixpkgs.nixlore.dev> <121497.rc626394899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121497#discussion_r626420448
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "goss";
> +    rev = "v${version}";
> +    sha256 = "1m5w5vwmc9knvaihk61848rlq7qgdyylzpcwi64z84rkw8qdnj6p";
> +  };
> +
> +  vendorSha256 = "1lyqjkwj8hybj5swyrv6357hs8sxmf4wim0c8yhfb9mv7fsxhrv7";
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X=main.version=${version}" ];

Thanks for pointing that out, I'll give `nixpkgs-hammering` a closer look :)
