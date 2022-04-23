From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pngtools: init at unstable-2022-03-14
Date: Sat, 23 Apr 2022 18:20:04 +0000
Message-ID: <169875.rc856962056@nixpkgs.nixlore.dev>
In-Reply-To: <169875.patch.268c17298a23@nixpkgs.nixlore.dev>
References: <169875@nixpkgs.nixlore.dev> <169875.patch.268c17298a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169875#discussion_r856962056
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngtools/default.nix b/pkgs/tools/graphics/pngtools/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  buildInputs = [ libpng12 ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/mikalstill/pngtools";
> +    description = "PNG manipulation tools";
> +    maintainers = with maintainers; [ zendo ];
> +    license = licenses.gpl2;

There is no mentioning by upstream that later releases of the GPL are supported.

```suggestion
    license = licenses.gpl2Only;
```
