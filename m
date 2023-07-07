From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aldente: init at 1.22
Date: Fri, 07 Jul 2023 20:10:07 +0000
Message-ID: <242000.rc1256407766@nixpkgs.nixlore.dev>
In-Reply-To: <242000.patch.f810e968e56c@nixpkgs.nixlore.dev>
References: <242000@nixpkgs.nixlore.dev> <242000.patch.f810e968e56c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242000#discussion_r1256407766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/aldente/default.nix b/pkgs/os-specific/darwin/aldente/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    echo "Attaching $mnt"
> +    /usr/bin/hdiutil attach -nobrowse -readonly $src -mountpoint $mnt
> +
> +    echo "What's in the mount dir"?
> +    ls -la $mnt/
> +
> +    echo "Copying contents"

```suggestion
```
phases are already announced and if things happen in the right phase there shouldn't be confusion
