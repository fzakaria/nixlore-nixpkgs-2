From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 19 Oct 2023 13:02:35 +0000
Message-ID: <258558.rc1365494408@nixpkgs.nixlore.dev>
In-Reply-To: <258558.rc1364139655@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.rc1364139655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1365494408
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c2/c2FmZQ/package.nix b/pkgs/by-name/c2/c2FmZQ/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  vendorHash = "sha256-ZgX4K40kVcghpAKoIc9m4Uk8mFfe4LsFJq00WpBcMH0=";
> +
> +  subPackages = [ "c2FmZQ-client" "c2FmZQ-server" ];
> +
> +  passthru.tests = { inherit (nixosTests) c2FmZQ; };
> +
> +  meta = with lib; {

I set the `c2FmZQ-client` as `mainProgram` now. We can always change it later if it doesn't make sense.
