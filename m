From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Mon, 23 Oct 2023 18:57:54 +0000
Message-ID: <232490.rc1369143996@nixpkgs.nixlore.dev>
In-Reply-To: <232490.patch.519dc43336de@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.patch.519dc43336de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1369143996
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netmeta/default.nix b/pkgs/tools/networking/netmeta/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = "sha256-sgv3WhtqMcZoUYmBBBKhgNtpRYdW9dMWbB+4L3Gyv5E=";
> +
> +  meta = with lib; {
> +    description = "scalable network observability toolkit optimized for performance";
> +    homepage = "https://github.com/monogon-dev/NetMeta";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ yuka ];

is this a package you are maintaining your self or the wdz team is maintaining? Also please specify a mainProgram
