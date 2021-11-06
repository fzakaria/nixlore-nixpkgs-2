From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 12:50:35 +0000
Message-ID: <144808.rc744121949@nixpkgs.nixlore.dev>
In-Reply-To: <144808.patch.039e37580aa9@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev> <144808.patch.039e37580aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#discussion_r744121949
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-aggregator/default.nix b/pkgs/development/tools/git-aggregator/default.nix
> @@ -31,7 +32,7 @@ python3Packages.buildPythonApplication rec {
>    '';

This appears to fix the build.
```suggestion
    git config --global pull.rebase false
  '';
```
