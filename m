From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Thu, 26 Aug 2021 14:05:06 +0000
Message-ID: <135789.rc696664539@nixpkgs.nixlore.dev>
In-Reply-To: <135789.patch.cc0ac2c9d438@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev> <135789.patch.cc0ac2c9d438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r696664539
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32874,4 +32874,8 @@ with pkgs;
>    zthrottle = callPackage ../tools/misc/zthrottle { };
>  
>    zktree = callPackage ../applications/misc/zktree {};
> +
> +  cisco-packet-tracer7 = callPackage ../applications/networking/cisco-packet-tracer/cisco-packet-tracer7.nix;
> +
> +  cisco-packet-tracer8 = callPackage ../applications/networking/cisco-packet-tracer/cisco-packet-tracer8.nix;

Will be great to sort the items alphabetically.

```suggestion
  cisco-packet-tracer7 = callPackage ../applications/networking/cisco-packet-tracer/cisco-packet-tracer7.nix { };

  cisco-packet-tracer8 = callPackage ../applications/networking/cisco-packet-tracer/cisco-packet-tracer8.nix { };
```
