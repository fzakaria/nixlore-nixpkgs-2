From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcumgr: init at unstable-2022-10-04
Date: Thu, 27 Jul 2023 00:32:58 +0000
Message-ID: <244930.rc1275607533@nixpkgs.nixlore.dev>
In-Reply-To: <244930.patch.50cdb7d329ea@nixpkgs.nixlore.dev>
References: <244930@nixpkgs.nixlore.dev> <244930.patch.50cdb7d329ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244930#discussion_r1275607533
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mcumgr/default.nix b/pkgs/tools/admin/mcumgr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Tool to communicate with and manage remote devices running an mcumgr server";
> +    homepage = "https://github.com/apache/mynewt-mcumgr-cli/";
> +    platforms = platforms.linux;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ pkharvey ];
> +  };

```suggestion
  meta = {
    description = "Tool to communicate with and manage remote devices running an mcumgr server";
    homepage = "https://github.com/apache/mynewt-mcumgr-cli/";
    platforms = lib.platforms.linux;
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ pkharvey ];
  };
```
