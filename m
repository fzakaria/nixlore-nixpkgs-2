From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempo: enable darwin build
Date: Tue, 03 Oct 2023 22:37:00 +0000
Message-ID: <258826.rc1344824296@nixpkgs.nixlore.dev>
In-Reply-To: <258826.patch.61894e23d663@nixpkgs.nixlore.dev>
References: <258826@nixpkgs.nixlore.dev> <258826.patch.61894e23d663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258826#discussion_r1344824296
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tracing/tempo/default.nix b/pkgs/servers/tracing/tempo/default.nix
> @@ -38,6 +38,6 @@ buildGoModule rec {
>      license = licenses.asl20;
>      homepage = "https://grafana.com/oss/tempo/";
>      maintainers = with maintainers; [ willibutz ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```

`buildGoModule` already has this as default, just drop the line.
