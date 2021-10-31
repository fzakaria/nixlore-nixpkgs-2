From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsh: init at 0.4.2
Date: Sun, 31 Oct 2021 21:49:41 +0000
Message-ID: <143818.rc739880862@nixpkgs.nixlore.dev>
In-Reply-To: <143818.patch.00af64cee3a1@nixpkgs.nixlore.dev>
References: <143818@nixpkgs.nixlore.dev> <143818.patch.00af64cee3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143818#discussion_r739880862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nsh/default.nix b/pkgs/shells/nsh/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    changelog = "https://github.com/nuta/nsh/raw/v${version}/docs/changelog.md";
> +    license = [ licenses.cc0 /* or */ licenses.mit ];
> +    maintainers = [ maintainers.marsam ];
> +  };
> +
> +  passthru = {
> +    shellPath = "/bin/nsh";
> +  };

This should be above meta.
