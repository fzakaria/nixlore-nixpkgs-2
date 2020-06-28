From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bully: 1.1 -> 1.4-00
Date: Sun, 28 Jun 2020 16:15:14 +0000
Message-ID: <91386.rc446669312@nixpkgs.nixlore.dev>
In-Reply-To: <91386.patch.772ce9d8702e@nixpkgs.nixlore.dev>
References: <91386@nixpkgs.nixlore.dev> <91386.patch.772ce9d8702e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91386#discussion_r446669312
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bully/default.nix b/pkgs/tools/networking/bully/default.nix
> @@ -1,33 +1,32 @@
> [...]
> -    repo = "bully";
>      owner = "aanarchyy";
> +    repo = "bully";
> +    rev = version;
> +    sha256 = "1qvbbf72ryd85bp4v62fk93ag2sn25rj7kipgagbv22hnq8yl3zd";
>    };
> +
>    buildInputs = [ openssl libpcap ];

Is it also possible to use openssl 1.1 here?
