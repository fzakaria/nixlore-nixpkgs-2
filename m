From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notsodeep: init at 2019.5.29
Date: Sun, 20 Dec 2020 13:29:06 +0000
Message-ID: <107254.rc546377361@nixpkgs.nixlore.dev>
In-Reply-To: <107254.patch.b4e6563868ea@nixpkgs.nixlore.dev>
References: <107254@nixpkgs.nixlore.dev> <107254.patch.b4e6563868ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107254#discussion_r546377361
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/notsodeep/default.nix b/pkgs/tools/networking/notsodeep/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "farukuzun";
> +    repo = "notsodeep";
> +    rev = "470532243bff92fd8314f3693c4748604078b484";
> +    sha256 = "0rzxszvjcv86516cv79zxs65jvd464483y6xv9g6l0bhjvrdr9kv";
> +  };
> +
> +  buildInputs = with pkgs; [ libnetfilter_queue libnfnetlink ];

```suggestion
  buildInputs = [ libnetfilter_queue libnfnetlink ];
```
