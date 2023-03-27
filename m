From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Mon, 27 Mar 2023 10:31:35 +0000
Message-ID: <215905.rc1149115506@nixpkgs.nixlore.dev>
In-Reply-To: <215905.rc1131161967@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.rc1131161967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1149115506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    cargoSha256 = "sha256-BHEFBrDrSZv9Bwl4q+MQA1BAoaJOxsNc/IK6ygrjwVY=";
> +
> +    doCheck = false;
> +
> +    nativeBuildInputs = [ pkg-config installShellFiles ];
> +    buildInputs = [ openssl.dev openssl ];
> +
> +    preConfigure = ''

That means that our cargo.lock is out of date and needs to be fixed, too.
