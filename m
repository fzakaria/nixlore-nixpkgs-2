From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Wed, 27 Apr 2022 16:14:47 +0000
Message-ID: <147786.rc859989935@nixpkgs.nixlore.dev>
In-Reply-To: <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev> <147786.patch.aeb936593cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#discussion_r859989935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35215,4 +35217,6 @@ with pkgs;
>    honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
>  
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
> +
> +  supergfxctl = callPackage ../tools/misc/supergfxctl { };

Please don't add things to the end of the list.
