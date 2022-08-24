From: "unhammer" <unhammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cg3: init at version 1.3.7
Date: Wed, 24 Aug 2022 07:56:47 +0000
Message-ID: <188011.rc953473911@nixpkgs.nixlore.dev>
In-Reply-To: <188011.rc953469353@nixpkgs.nixlore.dev>
References: <188011@nixpkgs.nixlore.dev> <188011.rc953469353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188011#discussion_r953473911
X-GitHub-Login: unhammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cg3/default.nix b/pkgs/development/interpreters/cg3/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    maintainers = [ lib.maintainers.unhammer ];
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.all;
> +  };
> +};
> +
> +in
> +  cg3

but I refer to cg3 in buildInputs to tests (got an error without that) – is there a better way to get cg3 into test dependencies?
