From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Tue, 15 Dec 2020 09:13:33 +0000
Message-ID: <106599.rc543171008@nixpkgs.nixlore.dev>
In-Reply-To: <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev> <106599.patch.fb024f50e555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#discussion_r543171008
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21250,54 +21244,59 @@ in
> [...]
>      };
>    };
> -  gnuradio3_7 = callPackage ../applications/radio/gnuradio/wrapper.nix {
> -    unwrapped = gnuradio3_7-unwrapped;
> -  };
> 
>    grandorgue = callPackage ../applications/audio/grandorgue { };
> +<<<<<<< HEAD

This seems to be a leftover conflict marker.
