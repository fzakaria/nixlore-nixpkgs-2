From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: 0.10.1 -> 0.11.3
Date: Sun, 20 Jun 2021 05:43:40 +0000
Message-ID: <127457.rc654880487@nixpkgs.nixlore.dev>
In-Reply-To: <127457.rc654839576@nixpkgs.nixlore.dev>
References: <127457@nixpkgs.nixlore.dev> <127457.rc654839576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127457#discussion_r654880487
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
> @@ -1,42 +1,35 @@
> [...]
> -  ];
> -
>    vendorSha256 = null;
>  
>    doCheck = false;
>  
> -  subPackages = [ "." ];
> +  buildFlagsArray = [ "-ldflags=-X main.version=${version} -X main.distribution=nix" ];

Thanks for the feedback
