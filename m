From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otel-cli: 0.0.20 -> 0.1.0
Date: Fri, 03 Feb 2023 00:33:41 +0000
Message-ID: <214237.rc1095229864@nixpkgs.nixlore.dev>
In-Reply-To: <214237.rc1095227359@nixpkgs.nixlore.dev>
References: <214237@nixpkgs.nixlore.dev> <214237.rc1095227359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214237#discussion_r1095229864
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -20,6 +20,8 @@ buildGoModule rec {
>        --replace 'const minimumPath = `/bin:/usr/bin`' 'const minimumPath = `${lib.makeBinPath [ getent ]}`'
>    '';
>  
> +  passthru.updateScript = nix-update-script {};

no push back at all, just curious what it did; thanks for the pointer
