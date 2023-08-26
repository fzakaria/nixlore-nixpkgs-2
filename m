From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neosay: init at 1.0.0
Date: Sat, 26 Aug 2023 14:23:34 +0000
Message-ID: <251455.rc1306445007@nixpkgs.nixlore.dev>
In-Reply-To: <251455.rc1306198646@nixpkgs.nixlore.dev>
References: <251455@nixpkgs.nixlore.dev> <251455.rc1306198646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251455#discussion_r1306445007
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/neosay/default.nix b/pkgs/applications/networking/instant-messengers/neosay/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorHash = "sha256-w0aZnel5Obq73UXcG9wmO9t/7qQTE8ru656u349cvzQ=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = "Pipe stdin to matrix";
> +    homepage = "https://github.com/donuts-are-good/neosay";
> +    license = with licenses; [ ];

FYI I changed nix-init a few days ago to write a more meaningful message, this will be available once I release 0.2.5

https://github.com/nix-community/nix-init/commit/811b0907729feb5a4f63470839aed8f4b2509ada
