From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocogitto: init as 4.0.1
Date: Sat, 18 Dec 2021 03:09:21 +0000
Message-ID: <151131.rc771774723@nixpkgs.nixlore.dev>
In-Reply-To: <151131.patch.e1b3d18cbc51@nixpkgs.nixlore.dev>
References: <151131@nixpkgs.nixlore.dev> <151131.patch.e1b3d18cbc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151131#discussion_r771774723
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cocogitto/default.nix b/pkgs/development/tools/cocogitto/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, rustPlatform, fetchFromGitHub }:
> +rustPlatform.buildRustPackage rec {
> +  pname = "cocogitto";
> +  version = "4.0.1";

```suggestion
  version = "4.0.1";

```
