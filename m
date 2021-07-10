From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule might produce different checksum depending on the platform (linux <> darwin)
Date: Sat, 10 Jul 2021 08:57:12 +0000
Message-ID: <129730.c877600501@nixpkgs.nixlore.dev>
In-Reply-To: <129730@nixpkgs.nixlore.dev>
References: <129730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129730#issuecomment-877600501
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> diff -rq /nix/store/9d1rp6pmfaa1sxj5ni40jd5xwwzwdhfc-telegraf-1.19.1-go-modules /nix/store/izq65v2jbqjfb29289hcpkwfkwb8yfqc-telegraf-1.19.1-go-modules
> Only in /nix/store/izq65v2jbqjfb29289hcpkwfkwb8yfqc-telegraf-1.19.1-go-modules/github.com/Microsoft: ApplicationInsights-Go
> Only in /nix/store/9d1rp6pmfaa1sxj5ni40jd5xwwzwdhfc-telegraf-1.19.1-go-modules/github.com: microsoft~nix~case~hack~1
> ```
> 
> https://github.com/NixOS/nixpkgs/blob/3f92843767e8e1b83b2401a9ccc44f8debc6919d/pkgs/tools/misc/opentelemetry-collector/default.nix#L18-L20
> 
> ```
> diff -rq /nix/store/x3mqwlqzrpgbnczsy8ca02ynnc1nsijv-opentelemetry-collector-0.26.0-go-modules /nix/store/naii9fxpfcr2kcj845g3b7hp9ghh6xbm-opentelemetry-collector-0.26.0-go-modules
> Only in /nix/store/x3mqwlqzrpgbnczsy8ca02ynnc1nsijv-opentelemetry-collector-0.26.0-go-modules/github.com/Microsoft: ApplicationInsights-Go
> Only in /nix/store/naii9fxpfcr2kcj845g3b7hp9ghh6xbm-opentelemetry-collector-0.26.0-go-modules/github.com: microsoft~nix~case~hack~1
> ```

I don't really understand the diff. Are there different files in both?
