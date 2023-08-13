From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpasn1: init at 20230207.0.0
Date: Sun, 13 Aug 2023 18:02:47 +0000
Message-ID: <248522.rc1292833835@nixpkgs.nixlore.dev>
In-Reply-To: <248522.rc1291746680@nixpkgs.nixlore.dev>
References: <248522@nixpkgs.nixlore.dev> <248522.rc1291746680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248522#discussion_r1292833835
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-r40czSLdjCYbt73zK7exCoP/kMq6+pyJfz9LKJLLaXM=";
> +  };
> +
> +  CFLAGS = ''-DDUMPASN1_CONFIG_PATH='"$(out)/etc/"' '';
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  patches = [ ./configpath.patch ];

Like I said, there is no PR, the patch will not be merged anywhere. There isn't even a version control system upstream. The patch is only pointing to a branch of my mirror.
