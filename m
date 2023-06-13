From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcher: 1.7.9 -> 1.18.4
Date: Tue, 13 Jun 2023 21:19:05 +0000
Message-ID: <237626.rc1228707662@nixpkgs.nixlore.dev>
In-Reply-To: <237626.r1478069371@nixpkgs.nixlore.dev>
References: <237626@nixpkgs.nixlore.dev> <237626.r1478069371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237626#discussion_r1228707662
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/etcher/1_18.nix b/pkgs/tools/misc/etcher/1_18.nix
> @@ -0,0 +1,82 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ gcc-unwrapped.lib ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Flash OS images to SD cards and USB drives, safely and easily";
> +    homepage = "https://etcher.io/";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.shou maintainers.jared-davis ];

```suggestion
    maintainers = with maintainers; [ shou jared-davis ];
```
