From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 04 Oct 2021 20:06:42 +0000
Message-ID: <136101.rc721680008@nixpkgs.nixlore.dev>
In-Reply-To: <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev> <136101.patch.0b2d9625c20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#discussion_r721680008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  variant = "oni2";
> +  license = {
> +    fullName = "Outrun Labs End User License Agreement";
> +    url = "https://github.com/onivim/oni2/blob/master/Outrun-Labs-EULA-v1.1.md";
> +    free = false;
> +  };
> +  version = "0.5.7";
> +  rev = "v0.5.7";

```suggestion
  rev = "v${version}";
```
