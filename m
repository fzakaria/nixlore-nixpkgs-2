From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Gaupol application
Date: Thu, 04 May 2023 13:59:18 +0000
Message-ID: <229802.rc1185063604@nixpkgs.nixlore.dev>
In-Reply-To: <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
References: <229802@nixpkgs.nixlore.dev> <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229802#discussion_r1185063604
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gaupol/default.nix b/pkgs/applications/video/gaupol/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "gaupol";
> +  version = "2.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "otsaloma";
> +    repo = "gaupol";
> +    rev = "51ae5c96e25fef795f29df0684f9c00e615e74e7";
> +    sha256 = "sha256-iF2ScQFYxYM2o18Cfy6U6JAZxIiZSsGrWEb4yjyECwc=";

```suggestion
    hash = "sha256-iF2ScQFYxYM2o18Cfy6U6JAZxIiZSsGrWEb4yjyECwc=";
```
