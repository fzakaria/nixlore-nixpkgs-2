From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nuget-to-nix: init
Date: Sat, 14 Aug 2021 05:45:21 +0000
Message-ID: <133588.rc688881593@nixpkgs.nixlore.dev>
In-Reply-To: <133588.patch.1ad800d91980@nixpkgs.nixlore.dev>
References: <133588@nixpkgs.nixlore.dev> <133588.patch.1ad800d91980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133588#discussion_r688881593
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nuget-to-nix/default.nix b/pkgs/build-support/nuget-to-nix/default.nix
> @@ -0,0 +1,6 @@
> +{ runCommandNoCC }:
> +
> +runCommandNoCC "nuget-to-nix" { preferLocalBuild = true; } ''
> +  mkdir -p $out/bin

```suggestion
```
