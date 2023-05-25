From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-webkit-debug-proxy: init at 1.9.0
Date: Thu, 25 May 2023 20:25:43 +0000
Message-ID: <232212.rc1205972256@nixpkgs.nixlore.dev>
In-Reply-To: <232212.patch.2529f1cf0a59@nixpkgs.nixlore.dev>
References: <232212@nixpkgs.nixlore.dev> <232212.patch.2529f1cf0a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232212#discussion_r1205972256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix b/pkgs/development/mobile/ios-webkit-debug-proxy/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      url = "https://github.com/google/ios-webkit-debug-proxy/commit/5ba30a2a67f39d25025cadf37c0eafb2e2d2d0a8.patch";
> +      sha256 = "sha256-2b9BjG9wkqO+ZfoBYYJvD2Db5Kr0F/MxKMTRsI0ea3s=";
> +    })
> +    # Examples compilation breaks with --disable-static, see https://github.com/google/ios-webkit-debug-proxy/issues/399
> +    ./0001-Don-t-compile-examples.patch
> +  ];
> +
> +  outputs = [ "dev" "out" ];

```suggestion
  outputs = [ "out" "dev" ];
```
