From: "alternateved" <alternateved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: init at 4.0.0
Date: Thu, 23 Jun 2022 17:18:32 +0000
Message-ID: <178758.rc905281096@nixpkgs.nixlore.dev>
In-Reply-To: <178758.rc905262211@nixpkgs.nixlore.dev>
References: <178758@nixpkgs.nixlore.dev> <178758.rc905262211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178758#discussion_r905281096
X-GitHub-Login: alternateved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35628,4 +35628,6 @@ with pkgs;
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
>  
>    mictray = callPackage ../tools/audio/mictray { };
> +
> +  tidal-hifi = callPackage ../applications/audio/tidal-hifi { };

That was my initial thought. I've corrected it. Thanks!
