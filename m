From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] efm-langserver: init at 0.0.31
Date: Sat, 01 May 2021 18:00:37 +0000
Message-ID: <121384.rc624543586@nixpkgs.nixlore.dev>
In-Reply-To: <121384.patch.75c3a68e2269@nixpkgs.nixlore.dev>
References: <121384@nixpkgs.nixlore.dev> <121384.patch.75c3a68e2269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121384#discussion_r624543586
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/efm-langserver/default.nix b/pkgs/development/tools/efm-langserver/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  name = "efm-langserver";
> +  version = "0.0.29";

```suggestion
  version = "0.0.29";
  
```
