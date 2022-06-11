From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Sat, 11 Jun 2022 23:41:39 +0000
Message-ID: <173937.rc895079067@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc895043380@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc895043380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r895079067
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    lz4
> +    openssl
> +    protobuf
> +    tinyxml-2
> +  ];
> +
> +  # runtime deps
> +  pythonPath = with python3.pkgs; [

I somehow missed the `with python3.pkgs`. Oops.
