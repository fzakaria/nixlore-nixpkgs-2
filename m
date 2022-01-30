From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeema: init at 1.7.0
Date: Sun, 30 Jan 2022 12:35:50 +0000
Message-ID: <157362.rc795175659@nixpkgs.nixlore.dev>
In-Reply-To: <157362.patch.223f5872f8e3@nixpkgs.nixlore.dev>
References: <157362@nixpkgs.nixlore.dev> <157362.patch.223f5872f8e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157362#discussion_r795175659
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34513,4 +34513,6 @@ with pkgs;
>    honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
>  
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
> +
> +  skeema = callPackage ../tools/system/skeema {};

Nitpicking: we try to roughly keep this file in alphabetical order (see the comment in the first line), can you move the line, maybe in the `### TOOLS` category?
