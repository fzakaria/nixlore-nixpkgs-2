From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordbook: init at unstable-2022-11-02
Date: Thu, 03 Nov 2022 00:40:42 +0000
Message-ID: <194581.rc1012407469@nixpkgs.nixlore.dev>
In-Reply-To: <194581@nixpkgs.nixlore.dev>
References: <194581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194581#discussion_r1012407469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-wn/default.nix b/pkgs/development/python-modules/python-wn/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-TghCKPKLxRTpvojmZi8tPGmU/D2W+weZl64PArAwDCE=";
> +  };
> +
> +  nativeBuildInputs = [ flit-core ];
> +
> +  propagatedBuildInputs = [ requests tomli ];
> +

There are tests https://github.com/goodmami/wn/tree/main/tests
