From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Thu, 13 Jul 2023 08:13:48 +0000
Message-ID: <243094.rc1262188792@nixpkgs.nixlore.dev>
In-Reply-To: <243094.patch.b1cf2cb35928@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev> <243094.patch.b1cf2cb35928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#discussion_r1262188792
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage-dashboard/default.nix b/pkgs/servers/homepage-dashboard/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  doDist = false;
> +
> +  passthru.tests = {
> +    inherit (nixosTests) homepage;
> +  };
> +
> +  meta = {

add `mainProgram = "homepage";` ?
