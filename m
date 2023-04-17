From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: init at 0.3.5
Date: Mon, 17 Apr 2023 19:30:27 +0000
Message-ID: <226032.rc1169189337@nixpkgs.nixlore.dev>
In-Reply-To: <226032.patch.ad15a6f12ce7@nixpkgs.nixlore.dev>
References: <226032@nixpkgs.nixlore.dev> <226032.patch.ad15a6f12ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226032#discussion_r1169189337
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-ktop/default.nix b/pkgs/applications/networking/cluster/kubectl-ktop/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "ktop";
> +  version = "0.3.0";

```suggestion
  version = "0.3.5";
```

https://github.com/vladimirvivien/ktop/releases/tag/v0.3.5 is out now (don't forget to update both hashes)
