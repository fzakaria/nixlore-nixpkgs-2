From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Init unixODBCDrivers.msodbcsql17 darwin
Date: Mon, 24 Jul 2023 09:32:51 +0000
Message-ID: <244648.rc1271997077@nixpkgs.nixlore.dev>
In-Reply-To: <244648.patch.2df48a4dc697@nixpkgs.nixlore.dev>
References: <244648@nixpkgs.nixlore.dev> <244648.patch.2df48a4dc697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244648#discussion_r1271997077
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix b/pkgs/development/libraries/unixODBCDrivers/msodbc/darwin.nix
> @@ -0,0 +1,66 @@
> [...]
> +    maintainers = with maintainers; [
> +      michaelCTS
> +    ];
> +    platforms = [
> +      "aarch64-darwin"
> +      "x86_64-darwin"
> +    ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

Does the tarball include any sources? If not we can probably set `dontBuild = true`.
