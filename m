From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astc-encoder: init at 2.5
Date: Sat, 10 Apr 2021 15:06:08 +0000
Message-ID: <119018.rc611055739@nixpkgs.nixlore.dev>
In-Reply-To: <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
References: <119018@nixpkgs.nixlore.dev> <119018.patch.d94462e97be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119018#discussion_r611055739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/astc-encoder/default.nix b/pkgs/tools/graphics/astc-encoder/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # Link binaries into environment and provide 'astcenc' link
> +  postInstall = ''
> +    mv $out/astcenc $out/bin
> +    ln -s astcenc-sse2 $out/bin/astcenc
> +  '';
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;

```suggestion
    homepage = "https://developer.arm.com/solutions/graphics";
```
