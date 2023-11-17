From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rancid: init at 3.13
Date: Fri, 17 Nov 2023 19:22:12 +0000
Message-ID: <196722.rc1397773016@nixpkgs.nixlore.dev>
In-Reply-To: <196722.rc1397129770@nixpkgs.nixlore.dev>
References: <196722@nixpkgs.nixlore.dev> <196722.rc1397129770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196722#discussion_r1397773016
X-GitHub-Login: peterhoeg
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

We need a telnet binary - this is just to make it more clear where it comes from.
