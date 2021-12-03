From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] curl: update build configuration
Date: Fri, 03 Dec 2021 18:27:50 +0000
Message-ID: <145610.rc762156666@nixpkgs.nixlore.dev>
In-Reply-To: <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
References: <145610@nixpkgs.nixlore.dev> <145610.patch.507301b3573d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145610#discussion_r762156666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4401,6 +4401,11 @@ with pkgs;
>      pslSupport = true;
>    };
>  
> +  curlHTTP3 = curl.override ({
> +    openssl = quictls;
> +    http3Support = true;
> +  });

The ``()`` are only required below because of the usage of ``//``.
