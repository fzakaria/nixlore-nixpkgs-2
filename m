From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akvcam: 1.1.1 -> 1.2.0
Date: Thu, 04 Feb 2021 08:37:32 +0000
Message-ID: <110741.c773132161@nixpkgs.nixlore.dev>
In-Reply-To: <110741@nixpkgs.nixlore.dev>
References: <110741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110741#issuecomment-773132161
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@austinbutler to build the module

```
nix-build -A linuxPackages-libre.akvcam
```

If you want to build a full kernel / configuration, you must set

```
boot.kernelPackages = pkgs.linuxPackage_libre;
boot.kernelModules = [ "akvcam" ];
```
