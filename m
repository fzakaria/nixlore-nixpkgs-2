From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tar2ext4: init at 0.8.20
Date: Wed, 18 Aug 2021 22:06:28 +0000
Message-ID: <134650.rc691636637@nixpkgs.nixlore.dev>
In-Reply-To: <134650.patch.d4cc8ca3d315@nixpkgs.nixlore.dev>
References: <134650@nixpkgs.nixlore.dev> <134650.patch.d4cc8ca3d315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134650#discussion_r691636637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/tar2ext4/default.nix b/pkgs/tools/filesystems/tar2ext4/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  sourceRoot = "source/cmd/tar2ext4";
> +  vendorSha256 = null;
> +
> +  meta = with lib; {
> +    description = "Convert a tar archive to an ext4 image";
> +    maintainers = with maintainers; [ qyliss ];
> +    license = licenses.mit;
> +    platforms = platforms.all;

```suggestion
```
set by buildGoModule to the right subset.
