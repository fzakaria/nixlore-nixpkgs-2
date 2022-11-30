From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubioath-flutter: init at 6.0.2
Date: Wed, 30 Nov 2022 13:18:52 +0000
Message-ID: <203743.rc1035958932@nixpkgs.nixlore.dev>
In-Reply-To: <203743.patch.e4f139a78e9a@nixpkgs.nixlore.dev>
References: <203743@nixpkgs.nixlore.dev> <203743.patch.e4f139a78e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203743#discussion_r1035958932
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Yubico Authenticator for Desktop";
> +    homepage = "https://github.com/Yubico/yubioath-flutter";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ lukegb ];
> +    platforms = builtins.attrNames vendorHashes;

```suggestion
    platforms = lib.attrNames vendorHashes;
```
