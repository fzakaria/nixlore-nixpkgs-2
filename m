From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: 1.18.1 -> 1.19.1
Date: Fri, 09 Jul 2021 08:42:02 +0000
Message-ID: <129649.rc666779822@nixpkgs.nixlore.dev>
In-Reply-To: <129649.rc666294752@nixpkgs.nixlore.dev>
References: <129649@nixpkgs.nixlore.dev> <129649.rc666294752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129649#discussion_r666779822
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
> @@ -12,10 +12,10 @@ buildGoModule rec {
> [...]
>      repo = "telegraf";
>      rev = "v${version}";
> -    sha256 = "sha256-iFigbnqUXWQrhDovwQYZsr8llkB9553c5LgcKJ78yZ4=";
> +    sha256 = "sha256-8shyNKwSg3pUxfQsIHBNnIaks/86vHuHN/SroDE3QFU=";
>    };
>  
> -  vendorSha256 = "sha256-m53S/L71nyioCBbIDDAWEnqStBdqTFGq16y5ozsXq1c=";
> +  vendorSha256 = "sha256-jP6P2NShzlFCptCQ04XY4cIrONNArwthiEONEo32Btw=";

It might be only soft-broken on darwin actually. Even if it does not compute the same hash itself, when the vendor derivations gets substituted, telegraf might be still build fine on macOS.
