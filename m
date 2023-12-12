From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 13:15:35 +0000
Message-ID: <232490.rc1423977325@nixpkgs.nixlore.dev>
In-Reply-To: <232490.patch.238db9c66b05@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev> <232490.patch.238db9c66b05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#discussion_r1423977325
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goflow2/1.x.nix b/pkgs/tools/networking/goflow2/1.x.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X=main.version=${version}"
> +  ];
> +
> +  vendorHash = "sha256-jWm/061alLKTzn53uKun1qj2TM77pjltQlZl1/dTd80=";
> +
> +  meta = with lib; {

`lib.getExe` in the module complains that `meta.mainProgram` is not set here.
