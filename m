From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rippled-validator-keys-tool:_20180927-d7774bc_?= =?utf-8?q?=E2=86=92_0.3.2?=
Date: Sun, 14 Feb 2021 17:46:24 +0000
Message-ID: <113127.rc575841217@nixpkgs.nixlore.dev>
In-Reply-To: <113127.patch.45e68ec5ed13@nixpkgs.nixlore.dev>
References: <113127@nixpkgs.nixlore.dev> <113127.patch.45e68ec5ed13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113127#discussion_r575841217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rippled/validator-keys-tool.nix b/pkgs/servers/rippled/validator-keys-tool.nix
> @@ -1,27 +1,29 @@
> [...]
> +    sha256 = "1irm8asp6plk9xw3ksf4fqnim8h0vj3h96w638lx71pga1h4zvmy";
>    };
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ openssl boost zlib rippled ];
> +  buildInputs = [ openssl boost zlib icu rippled ];
>  
>    hardeningDisable = ["format"];

Did you check if this is still necessary?
