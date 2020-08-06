From: "w4" <w4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.11.3 -> 0.16.1, move to buildGoModule
Date: Thu, 06 Aug 2020 23:04:02 +0000
Message-ID: <93827.rc466731168@nixpkgs.nixlore.dev>
In-Reply-To: <93827.rc462148106@nixpkgs.nixlore.dev>
References: <93827@nixpkgs.nixlore.dev> <93827.rc462148106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93827#discussion_r466731168
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tilt/default.nix b/pkgs/applications/networking/cluster/tilt/default.nix
> @@ -1,24 +1,23 @@
> [...]
> -
> -  goPackagePath = "github.com/windmilleng/tilt";
> +  vendorSha256 = "1yzqkmjacvzabhw7l70pf3fqkxjd4r1vjniaakwf5k3mr7sj077n";
>  
>    subPackages = [ "cmd/tilt" ];
>  
> -  buildFlagsArray = ("-ldflags=-X main.version=${version} -X main.date=2020-01-25");
> +  buildFlagsArray = [ "-ldflags=-X main.version=${version} -X main.date=2020-07-23" ];

Agreed, I've now removed this. Thanks for the review, a new version has come out since this - lets continue in #94827. Cheers
