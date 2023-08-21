From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cambrinary: init at unstable-2023-07-16
Date: Mon, 21 Aug 2023 00:46:43 +0000
Message-ID: <250422.rc1299473303@nixpkgs.nixlore.dev>
In-Reply-To: <250422.patch.1d9cc8e41447@nixpkgs.nixlore.dev>
References: <250422@nixpkgs.nixlore.dev> <250422.patch.1d9cc8e41447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250422#discussion_r1299473303
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cambrinary/default.nix b/pkgs/applications/misc/cambrinary/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    beautifulsoup4
> +  ];
> +
> +  pythonImportsCheck = [ "cambrinary" ];
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "";

Why empty?
