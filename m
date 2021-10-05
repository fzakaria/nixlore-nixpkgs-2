From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-domain-list-community: init at 20211005
Date: Tue, 05 Oct 2021 09:13:12 +0000
Message-ID: <140555.rc722045573@nixpkgs.nixlore.dev>
In-Reply-To: <140555.patch.aefde7c02ad5@nixpkgs.nixlore.dev>
References: <140555@nixpkgs.nixlore.dev> <140555.patch.aefde7c02ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140555#discussion_r722045573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/v2ray-domain-list-community/default.nix b/pkgs/data/misc/v2ray-domain-list-community/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, buildGoModule, fetchFromGitHub, lib }:
> +
> +let
> +  pname = "v2ray-domain-list-community";
> +  version = "20211005";

```suggestion
  version = "20211005043132";
```
