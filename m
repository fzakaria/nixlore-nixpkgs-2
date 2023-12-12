From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 13:56:22 +0000
Message-ID: <232490.rc1424030016@nixpkgs.nixlore.dev>
In-Reply-To: <232490.rc1369143996@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.rc1369143996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1424030016
X-GitHub-Login: yu-re-ka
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

sorry, I don't know what to set as the mainProgram here, it is not really applicable, since there is not _the_ netmeta server binary
