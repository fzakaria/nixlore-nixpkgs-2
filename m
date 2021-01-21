From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocoap: init at 0.4b3
Date: Thu, 21 Jan 2021 14:37:35 +0000
Message-ID: <109482.rc561929478@nixpkgs.nixlore.dev>
In-Reply-To: <109482.rc559124066@nixpkgs.nixlore.dev>
References: <109482@nixpkgs.nixlore.dev> <109482.rc559124066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109482#discussion_r561929478
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocoap/default.nix b/pkgs/development/python-modules/aiocoap/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    websockets
> +  ];
> +
> +  # Exclude failing test
> +  disabledTests = [
> +    "test_is_successful"
> +    "test_oscore_plugtest"
> +  ];

Thanks, changed.
