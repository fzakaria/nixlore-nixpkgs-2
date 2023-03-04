From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isolate: init at 1.10
Date: Sat, 04 Mar 2023 12:05:54 +0000
Message-ID: <219479.rc1125453795@nixpkgs.nixlore.dev>
In-Reply-To: <219479.r1325002765@nixpkgs.nixlore.dev>
References: <219479@nixpkgs.nixlore.dev> <219479.r1325002765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219479#discussion_r1125453795
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/isolate/default.nix b/pkgs/os-specific/linux/isolate/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp ./isolate $out/bin/
> +    cp ./isolate.1 $out/share/man/man1/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Sandbox for securely executing untrusted programs";
> +    homepage = "https://github.com/ioi/isolate";
> +    license = with licenses; [ gpl2 ];

```suggestion
    license = lib.licenses.gpl2Plus;
```
