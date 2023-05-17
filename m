From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose: init at 3.11.2
Date: Wed, 17 May 2023 21:03:37 +0000
Message-ID: <232485.rc1197051986@nixpkgs.nixlore.dev>
In-Reply-To: <232485.patch.0f1dcf110409@nixpkgs.nixlore.dev>
References: <232485@nixpkgs.nixlore.dev> <232485.patch.0f1dcf110409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232485#discussion_r1197051986
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goose/default.nix b/pkgs/tools/misc/goose/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pressly";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-D/mWzDsGNftl0ldNpWt/98b2o5fWk4Jxb5zEIAqTPs0=";
> +  };
> +
> +  vendorHash = "sha256-n5aUV+FXjfAmzToRH/v4Rq9/sUkmVaSvo32058q/3nE=";

```suggestion
  proxyVendor = true;
  vendorHash = "sha256-6KqYafXtTLmiYrKabuPaszzkN5P3uZDl4LWo1tat/Bk=";
```
