From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbidled: init at unstable-2022-10-30
Date: Mon, 12 Dec 2022 13:05:39 +0000
Message-ID: <197988.rc1045805277@nixpkgs.nixlore.dev>
In-Reply-To: <197988.patch.41f5d8a1f468@nixpkgs.nixlore.dev>
References: <197988@nixpkgs.nixlore.dev> <197988.patch.41f5d8a1f468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197988#discussion_r1045805277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mbidled/default.nix b/pkgs/tools/networking/mbidled/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    libev openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "run command on mailbox change";
> +    homepage = "https://github.com/zsugabubus/mbidled";
> +    license = licenses.unlicense;
> +    maintainers = with maintainers; [ laalsaas ];

We should set platforms especially if it should be build on darwin on the hydra
