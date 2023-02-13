From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros: init at 0.19.3
Date: Mon, 13 Feb 2023 08:40:24 +0000
Message-ID: <216044.rc1104142872@nixpkgs.nixlore.dev>
In-Reply-To: <216044.patch.2a19ad998911@nixpkgs.nixlore.dev>
References: <216044@nixpkgs.nixlore.dev> <216044.patch.2a19ad998911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216044#discussion_r1104142872
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ouroboros/default.nix b/pkgs/applications/networking/ouroboros/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    protobuf
> +    protobufc
> +    systemd
> +  ];
> +  cmakeFlags = [ "-DSYSTEMD_UNITDIR=${placeholder "out"}/etc/systemd/system" ];
> +  meta = {
> +    description = "A future network prototype descended from RINA";
> +    homepage = https://ouroboros.rocks/;

```suggestion
    homepage = "https://ouroboros.rocks/";
```
