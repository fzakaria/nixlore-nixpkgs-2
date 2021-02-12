From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockle: init at 0.3.1
Date: Fri, 12 Feb 2021 14:57:39 +0000
Message-ID: <112906.rc575283700@nixpkgs.nixlore.dev>
In-Reply-To: <112906.patch.a66a0f8b61b0@nixpkgs.nixlore.dev>
References: <112906@nixpkgs.nixlore.dev> <112906.patch.a66a0f8b61b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112906#discussion_r575283700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dockle/default.nix b/pkgs/development/tools/dockle/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +
> +  preCheck = ''
> +    # Remove tests that use networking
> +    rm -r pkg/scanner/scan_test.go pkg/utils/fetch_test.go

```suggestion
    rm pkg/scanner/scan_test.go pkg/utils/fetch_test.go
```
