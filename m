From: "SajjadPourali" <SajjadPourali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] narrowlink: init at 0.1.4
Date: Thu, 17 Aug 2023 16:48:19 +0000
Message-ID: <248723.rc1297486317@nixpkgs.nixlore.dev>
In-Reply-To: <248723.rc1296498976@nixpkgs.nixlore.dev>
References: <248723@nixpkgs.nixlore.dev> <248723.rc1296498976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248723#discussion_r1297486317
X-GitHub-Login: SajjadPourali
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

Done - https://github.com/narrowlink/narrowlink/commit/37def5c5cfd62a4d623d92fdf03d4e8d3eac0e08
