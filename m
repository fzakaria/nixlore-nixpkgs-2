From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r128gain: add unfree derivation to download test files
Date: Tue, 27 Apr 2021 11:19:25 +0000
Message-ID: <120788.rc621112366@nixpkgs.nixlore.dev>
In-Reply-To: <120788.patch.2a8a16dc08c2@nixpkgs.nixlore.dev>
References: <120788@nixpkgs.nixlore.dev> <120788.patch.2a8a16dc08c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120788#discussion_r621112366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/r128gain/test-files.nix b/pkgs/applications/audio/r128gain/test-files.nix
> @@ -0,0 +1,76 @@
> [...]
> +    description = "Test files for r128gain";
> +    homepage = "https://github.com/desbma/r128gain";
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.AluisioASG ];
> +    platforms = platforms.all;
> +  };
> +}
> +

One final new line to much.
