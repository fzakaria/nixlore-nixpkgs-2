From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checkip: init at 0.2.2
Date: Fri, 03 Sep 2021 21:00:04 +0000
Message-ID: <136617.rc702158341@nixpkgs.nixlore.dev>
In-Reply-To: <136617.patch.827f4df4eb1e@nixpkgs.nixlore.dev>
References: <136617@nixpkgs.nixlore.dev> <136617.patch.827f4df4eb1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136617#discussion_r702158341
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1296,6 +1296,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  checkip = callPackage ../tools/networking/checkip {  };

```suggestion
  checkip = callPackage ../tools/networking/checkip { };
```
