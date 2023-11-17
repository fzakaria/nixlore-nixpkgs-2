From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rancid: init at 3.13
Date: Fri, 17 Nov 2023 11:32:03 +0000
Message-ID: <196722.rc1397129770@nixpkgs.nixlore.dev>
In-Reply-To: <196722.patch.bcd030f086bd@nixpkgs.nixlore.dev>
References: <196722@nixpkgs.nixlore.dev> <196722.patch.bcd030f086bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196722#discussion_r1397129770
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rancid/package.nix b/pkgs/by-name/ra/rancid/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  # these are binaries, not scripts
> +  needsBin = {
> +    hlogin = [ (placeholder "out") ];
> +    ulogin = [ (placeholder "out") ];
> +    rancid-cvs = [ git ];
> +  };
> +
> +  telnet' = inetutils;

Why is this variable naming needed?
