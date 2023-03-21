From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bqn386: init at unstable-2022-05-16
Date: Tue, 21 Mar 2023 00:41:12 +0000
Message-ID: <222075.rc1142800530@nixpkgs.nixlore.dev>
In-Reply-To: <222075.patch.04466e2987aa@nixpkgs.nixlore.dev>
References: <222075@nixpkgs.nixlore.dev> <222075.patch.04466e2987aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222075#discussion_r1142800530
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/bqn386/default.nix b/pkgs/data/fonts/bqn386/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenvNoCC, fetchFromGitHub }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "BQN386";

Almost forgot!
```suggestion
  pname = "bqn386";
```
