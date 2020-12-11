From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: init at 0.2.0
Date: Fri, 11 Dec 2020 20:47:00 +0000
Message-ID: <106546.rc541272017@nixpkgs.nixlore.dev>
In-Reply-To: <106546.rc540793412@nixpkgs.nixlore.dev>
References: <106546@nixpkgs.nixlore.dev> <106546.rc540793412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106546#discussion_r541272017
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nerdctl/default.nix b/pkgs/applications/networking/cluster/nerdctl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  buildFlagsArray = [
> +    "-ldflags="
> +    "-w"
> +    "-s"
> +    "-X github.com/AkihiroSuda/nerdctl/pkg/version.Version=v${version}"
> +  ];
> +

Ill swap it in a bit
