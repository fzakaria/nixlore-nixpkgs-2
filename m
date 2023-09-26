From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimblast: init at unstable-2023-09-06
Date: Tue, 26 Sep 2023 23:47:04 +0000
Message-ID: <241197.rc1337883017@nixpkgs.nixlore.dev>
In-Reply-To: <241197.patch.6af7fbb71441@nixpkgs.nixlore.dev>
References: <241197@nixpkgs.nixlore.dev> <241197.patch.6af7fbb71441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241197#discussion_r1337883017
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimblast/package.nix b/pkgs/by-name/gr/grimblast/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    scdoc

scdoc is usually run during the build so nativeBuildInputs
