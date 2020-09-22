From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacnet-stack: init at 1.0.0
Date: Tue, 22 Sep 2020 16:25:05 +0000
Message-ID: <96872.rc492871562@nixpkgs.nixlore.dev>
In-Reply-To: <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
References: <96872@nixpkgs.nixlore.dev> <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96872#discussion_r492871562
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -144,6 +144,8 @@ in
>  
>    avro-tools = callPackage ../development/tools/avro-tools { };
>  
> +  bacnet-stack = callPackage ../tools/networking/bacnet-stack/default.nix {};

unnecessary
```suggestion
  bacnet-stack = callPackage ../tools/networking/bacnet-stack {};
```
