From: "shayne" <shayne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gokrazy: init at unstable-2023-08-12
Date: Sat, 26 Aug 2023 00:22:04 +0000
Message-ID: <251277.rc1306241142@nixpkgs.nixlore.dev>
In-Reply-To: <251277.rc1305340929@nixpkgs.nixlore.dev>
References: <251277@nixpkgs.nixlore.dev> <251277.rc1305340929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251277#discussion_r1306241142
X-GitHub-Login: shayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/gok/default.nix b/pkgs/development/misc/gok/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
> +
> +  subPackages = [ "cmd/gok" ];
> +
> +  meta = with lib; {
> +    description = "Turn your Go program(s) into an appliance running on the Raspberry Pi 3, Pi 4, Pi Zero 2 W, or amd64 PCs!";
> +    homepage = "https://github.com/gokrazy/gokrazy";
> +    license = licenses.bsd3;

Sure! Done.
