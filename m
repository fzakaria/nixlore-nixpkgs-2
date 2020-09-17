From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuid: init at 20200427
Date: Thu, 17 Sep 2020 17:18:44 +0000
Message-ID: <98167.rc490428893@nixpkgs.nixlore.dev>
In-Reply-To: <98167.rc490423623@nixpkgs.nixlore.dev>
References: <98167@nixpkgs.nixlore.dev> <98167.rc490423623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98167#discussion_r490428893
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpuid/default.nix b/pkgs/os-specific/linux/cpuid/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # For pod2man during the build process.
> +  nativeBuildInputs = [ perl ];
> +
> +  # As runtime dependency for cpuinfo2cpuid.
> +  buildInputs = [ perl ];
> +
> +  # The Makefile hardcodes $(BUILDROOT)/usr as installation
> +  # destinatin. Just nuke all mentions of /usr to get the right

Fixed. Thanks.
