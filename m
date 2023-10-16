From: "simsor" <simsor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passwdqc: init at 2.0.3
Date: Mon, 16 Oct 2023 15:21:31 +0000
Message-ID: <260903.rc1360850349@nixpkgs.nixlore.dev>
In-Reply-To: <260903.rc1360817354@nixpkgs.nixlore.dev>
References: <260903@nixpkgs.nixlore.dev> <260903.rc1360817354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260903#discussion_r1360850349
X-GitHub-Login: simsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "password/passphrase strength checking and enforcement";
> +    homepage = "https://www.openwall.com/passwdqc/";
> +    license = licenses.bsd0;
> +    maintainers = [ maintainers.simsor ];
> +  };

The [PLATFORMS](https://www.openwall.com/passwdqc/PLATFORMS) file does not list macOS as a supported target. I will add a `platforms` field targeting Linux only
