From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubihsm-connector: init at 3.0.2
Date: Wed, 11 May 2022 22:56:22 +0000
Message-ID: <169682.rc870815405@nixpkgs.nixlore.dev>
In-Reply-To: <169682.rc870813301@nixpkgs.nixlore.dev>
References: <169682@nixpkgs.nixlore.dev> <169682.rc870813301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169682#discussion_r870815405
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-connector/default.nix b/pkgs/tools/security/yubihsm-connector/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  preBuild = "go generate";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ libusb ];
> +
> +  meta = with lib; {
> +    homepage = "https://developers.yubico.com/yubihsm-connector/";

There is no upstream description. Should I make up my own?
