From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.fbtftp: init at 0.4
Date: Tue, 27 Apr 2021 14:19:52 +0000
Message-ID: <120871.rc621256185@nixpkgs.nixlore.dev>
In-Reply-To: <120871.patch.cc448f6a0ce6@nixpkgs.nixlore.dev>
References: <120871@nixpkgs.nixlore.dev> <120871.patch.cc448f6a0ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120871#discussion_r621256185
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fbtftp/default.nix b/pkgs/development/python-modules/fbtftp/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    sha256 = "0qbfwk2qbbv8z0mf3hyykkp32lisv7g64w26ki7rf8nifj2lgnn6";
> +  };
> +  
> +  meta = {
> +    description = "Facebook's implementation of a dynamic TFTP server framework";
> +    homepage = "https://github.com/facebook/fbtftp";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ guibou french-isotope ];

See my comment about lowercase / upper case.
