From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-domain-list-community: init at 20211005
Date: Tue, 05 Oct 2021 09:13:18 +0000
Message-ID: <140555.rc722045669@nixpkgs.nixlore.dev>
In-Reply-To: <140555.patch.aefde7c02ad5@nixpkgs.nixlore.dev>
References: <140555@nixpkgs.nixlore.dev> <140555.patch.aefde7c02ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140555#discussion_r722045669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/v2ray-domain-list-community/default.nix b/pkgs/data/misc/v2ray-domain-list-community/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +let
> +  pname = "v2ray-domain-list-community";
> +  version = "20211005";
> +  src = fetchFromGitHub {
> +    owner = "v2fly";
> +    repo = "domain-list-community";
> +    rev = "d750029bb7a1b10e38f4dad4a7a1e9446cc8171a";

```suggestion
    rev = version;
```
