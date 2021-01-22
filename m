From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadered: init at 1.4.1
Date: Fri, 22 Jan 2021 08:59:35 +0000
Message-ID: <100140.rc562481585@nixpkgs.nixlore.dev>
In-Reply-To: <100140.patch.acae9b0336b7@nixpkgs.nixlore.dev>
References: <100140@nixpkgs.nixlore.dev> <100140.patch.acae9b0336b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100140#discussion_r562481585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6905,6 +6905,8 @@ in
>  
>    shadowsocks-libev = callPackage ../tools/networking/shadowsocks-libev { };
>  
> +  shadered = callPackage ../development/tools/shadered{ };

```suggestion
  shadered = callPackage ../development/tools/shadered { };
```
