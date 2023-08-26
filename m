From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neosay: init at 1.0.0
Date: Sat, 26 Aug 2023 00:11:52 +0000
Message-ID: <251455.rc1306239308@nixpkgs.nixlore.dev>
In-Reply-To: <251455.rc1306215273@nixpkgs.nixlore.dev>
References: <251455@nixpkgs.nixlore.dev> <251455.rc1306215273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251455#discussion_r1306239308
X-GitHub-Login: h7x4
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
> +    license = licenses.unfree;

> Anyways I opend a issue telling them about the missing license file

me too.... donuts-are-good/neosay#3
