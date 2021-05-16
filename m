From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dduper: init at v0.04
Date: Sun, 16 May 2021 08:43:28 +0000
Message-ID: <123089.rc633062983@nixpkgs.nixlore.dev>
In-Reply-To: <123089.patch.ec2c8dfc2bd0@nixpkgs.nixlore.dev>
References: <123089@nixpkgs.nixlore.dev> <123089.patch.ec2c8dfc2bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123089#discussion_r633062983
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out/bin
> +    install -m755 ./dduper $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fast block-level out-of-band BTRFS deduplication tool.";
> +    homepage = "https://github.com/Lakshmipathi/dduper";
> +    license = licenses.gpl2;

Please precise gpl2Only or gpl2Plus
