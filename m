From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Tue, 17 Jan 2023 00:41:29 +0000
Message-ID: <210190.rc1071649087@nixpkgs.nixlore.dev>
In-Reply-To: <210190.rc1071648719@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev> <210190.rc1071648719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#discussion_r1071649087
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zram-generator/default.nix b/pkgs/tools/system/zram-generator/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    systemd
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"

What's the rationale?
