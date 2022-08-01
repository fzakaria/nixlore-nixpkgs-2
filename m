From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 23:50:50 +0000
Message-ID: <181723.rc934999639@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc934977523@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc934977523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r934999639
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +    owner = "mhx";
> +    repo = "dwarfs";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-bGJkgcq8JxueRTX08QpJv1A0O5wXbiIgUY7BrY0Ln/M=";
> +  };
> +
> +  # taken from @tpwrules's derivation

Can always just add them as a co-author on the commit in that case.
