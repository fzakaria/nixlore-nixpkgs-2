From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesher: init at 0.2.6
Date: Mon, 31 Oct 2022 23:31:59 +0000
Message-ID: <194169.rc1009954837@nixpkgs.nixlore.dev>
In-Reply-To: <194169.patch.5cb30bdd97e7@nixpkgs.nixlore.dev>
References: <194169@nixpkgs.nixlore.dev> <194169.patch.5cb30bdd97e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194169#discussion_r1009954837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wesher/default.nix b/pkgs/servers/wesher/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-EIajvcBhS5G9dJzRgXhnD1QKOAhmzngdyCU4L7itT8U=";
> +  };
> +
> +  vendorSha256 = "sha256-BZzhBC4C0OoAxUEDROkggCQF35C9Z4+0/Jk0ZD8Hz1s=";
> +
> +  ldflags = [
> +    "-X main.version=${version}"

```suggestion
    "-s" "-w" "-X main.version=${version}"
```
