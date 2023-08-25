From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarr: 2.3 -> 2.4
Date: Fri, 25 Aug 2023 12:40:18 +0000
Message-ID: <251350.rc1305609367@nixpkgs.nixlore.dev>
In-Reply-To: <251350.patch.2cf66b1ab660@nixpkgs.nixlore.dev>
References: <251350@nixpkgs.nixlore.dev> <251350.patch.2cf66b1ab660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251350#discussion_r1305609367
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/yarr/default.nix b/pkgs/applications/networking/feedreaders/yarr/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo = "yarr";
>      rev = "v${version}";
> -    hash = "sha256-LW0crWdxS6zcY5rxR0F2FLDYy9Ph2ZKyB/5VFVss+tA=";
> +    hash = "sha256-ZMQ+IX8dZuxyxQhD/eWAe4bGGCVcaCeVgF+Wqs79G+k=";
>    };
>  
> -  vendorHash = "sha256-yXnoibqa0+lHhX3I687thGgasaVeNiHpGFmtEnH7oWY=";
> +  vendorHash = null;

I don't know what this means, so I guess I will not merge this now. Can someone with go packaging experience decide?
