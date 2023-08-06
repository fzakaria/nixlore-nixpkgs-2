From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tigerbeetle: init at unstable-2022-09-30
Date: Sun, 06 Aug 2023 11:58:13 +0000
Message-ID: <194099.rc1285207985@nixpkgs.nixlore.dev>
In-Reply-To: <194099.patch.e9a48b35f5ed@nixpkgs.nixlore.dev>
References: <194099@nixpkgs.nixlore.dev> <194099.patch.e9a48b35f5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194099#discussion_r1285207985
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tigerbeetle/default.nix b/pkgs/servers/tigerbeetle/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    mkdir -p $out/bin
> +    mv zig-out/bin/tigerbeetle $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Please remove `with lib;`
