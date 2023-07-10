From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coloquinte: init at 0.3.1
Date: Mon, 10 Jul 2023 14:06:45 +0000
Message-ID: <237611.rc1258326251@nixpkgs.nixlore.dev>
In-Reply-To: <237611.patch.de3cc6244aec@nixpkgs.nixlore.dev>
References: <237611@nixpkgs.nixlore.dev> <237611.patch.de3cc6244aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237611#discussion_r1258326251
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/electronics/coloquinte/default.nix b/pkgs/development/libraries/science/electronics/coloquinte/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, lemon-graph, eigen, boost
> +}:

```suggestion
{ lib, 
. stdenv
, fetchFromGitHub
, cmake
, lemon-graph
, eigen
, boost
}:
```
