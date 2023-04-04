From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dec-decode: init at unstable-2022-12-24
Date: Tue, 04 Apr 2023 09:35:34 +0000
Message-ID: <224426.rc1156988753@nixpkgs.nixlore.dev>
In-Reply-To: <224426.patch.3b279c6c1871@nixpkgs.nixlore.dev>
References: <224426@nixpkgs.nixlore.dev> <224426.patch.3b279c6c1871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224426#discussion_r1156988753
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dec-decode/default.nix b/pkgs/development/tools/dec-decode/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +buildGoModule rec {
> +  pname = "dec-decode";
> +  version = "2023-04-03-git";

```suggestion
  version = "unstable-2023-04-03";
```
