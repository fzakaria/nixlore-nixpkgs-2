From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] melody: init at 2.2.1
Date: Mon, 14 Sep 2020 20:56:07 +0000
Message-ID: <97995.rc488214831@nixpkgs.nixlore.dev>
In-Reply-To: <97995.patch.4392f533e673@nixpkgs.nixlore.dev>
References: <97995@nixpkgs.nixlore.dev> <97995.patch.4392f533e673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97995#discussion_r488214831
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27968,4 +27968,6 @@ in
>  
>    unifi-poller = callPackage ../servers/monitoring/unifi-poller {};
>  
> +  melody = callPackage ../applications/audio/melody {};
> +

This typically wouldn't get put at the end, but would probably be sorted into semi-alphabetical order in the range of lines 20000+ (don't have the file in front of me, so rough range)
