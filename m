From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sn: init at 0.3.8
Date: Wed, 16 Aug 2023 19:54:02 +0000
Message-ID: <248971.rc1296363337@nixpkgs.nixlore.dev>
In-Reply-To: <248971.patch.ad44a20b0014@nixpkgs.nixlore.dev>
References: <248971@nixpkgs.nixlore.dev> <248971.patch.ad44a20b0014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248971#discussion_r1296363337
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/news/sn/default.nix b/pkgs/servers/news/sn/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    ucspi-tcp
> +    zlib
> +  ];
> +
> +  preInstall = ''
> +    mkdir -p $out/sbin $out/man/man8
> +  '';
> +  meta = {

```suggestion
  '';

  meta = {
```
