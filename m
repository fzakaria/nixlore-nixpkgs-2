From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteto: init at 1.8.15
Date: Fri, 30 Apr 2021 06:44:44 +0000
Message-ID: <93583.rc623647158@nixpkgs.nixlore.dev>
In-Reply-To: <93583.patch.26c7046f06a1@nixpkgs.nixlore.dev>
References: <93583@nixpkgs.nixlore.dev> <93583.patch.26c7046f06a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93583#discussion_r623647158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/okteto/default.nix b/pkgs/development/tools/okteto/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
> +
> +buildGoModule rec {
> +  pname = "okteteo";
> +  version = "1.8.15";
> +

```suggestion

  src = fetchFromGitHub {
    owner = "okteto";
    repo = "okteto";
    rev = version;
    sha256 = "0eFo0gYciLoHIebMRMqrOMMclG23D9mRoxCQIffvSP0=";
  };

  vendorSha256 = "5F/SXs5jqLfZXqXPO93KCfDneDcCZNzjhYJ4jqzkfuw=";

```
