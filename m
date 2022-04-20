From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metal-cli: 0.7.3 -> 0.7.4
Date: Wed, 20 Apr 2022 16:43:34 +0000
Message-ID: <169087.rc854348274@nixpkgs.nixlore.dev>
In-Reply-To: <169087.patch.e148dfe8b866@nixpkgs.nixlore.dev>
References: <169087@nixpkgs.nixlore.dev> <169087.patch.e148dfe8b866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169087#discussion_r854348274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metal-cli/default.nix b/pkgs/development/tools/metal-cli/default.nix
> @@ -2,23 +2,28 @@
> [...]
> -    sha256 = "sha256-PsTQuEbo1ReWwZV4D14mEGsU99j49kleiL/6Xyk+g9s=";
> +    sha256 = "sha256-muhHBUb5Ttj4n6fJzIJMqics5rKupeSBZAd4JxZUe64=";
>    };
>  
> +  vendorSha256 = "sha256-F8d5i9jvjY11Pv6w0ZXI3jr0Wix++B/w9oRTuJGpQfE=";
> +
>    ldflags = [
>      "-X github.com/equinix/metal-cli/cmd.Version=${version}"

```suggestion
    "-s" "-w" "-X github.com/equinix/metal-cli/cmd.Version=${version}"
```
