From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] narrowlink: init at 0.1.4
Date: Wed, 16 Aug 2023 22:31:27 +0000
Message-ID: <248723.rc1296498976@nixpkgs.nixlore.dev>
In-Reply-To: <248723.patch.2f10a5fc33ab@nixpkgs.nixlore.dev>
References: <248723@nixpkgs.nixlore.dev> <248723.patch.2f10a5fc33ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248723#discussion_r1296498976
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/narrowlink/default.nix b/pkgs/tools/networking/narrowlink/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock

Would be nice if upstream kept this in version control.  Maybe ask them?
