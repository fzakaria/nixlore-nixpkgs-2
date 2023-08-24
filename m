From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] narrowlink: init at 0.1.4
Date: Thu, 24 Aug 2023 07:52:01 +0000
Message-ID: <248723.rc1303944556@nixpkgs.nixlore.dev>
In-Reply-To: <248723.patch.2f10a5fc33ab@nixpkgs.nixlore.dev>
References: <248723@nixpkgs.nixlore.dev> <248723.patch.2f10a5fc33ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248723#discussion_r1303944556
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/narrowlink/default.nix b/pkgs/tools/networking/narrowlink/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk_11_0.frameworks.IOKit
> +    darwin.apple_sdk_11_0.frameworks.Security
> +  ];
> +
> +  meta = {
> +    description = "Narrowlink securely connects devices and services together, even when both nodes are behind separate NAT";

Damn, I forgot to remove the package name from the description. I guess its for the next update then :shrug: .
