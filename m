From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hysteria: init at 1.1.0
Date: Sun, 07 Aug 2022 12:27:40 +0000
Message-ID: <184591.rc939659797@nixpkgs.nixlore.dev>
In-Reply-To: <184591.patch.17819194f7e2@nixpkgs.nixlore.dev>
References: <184591@nixpkgs.nixlore.dev> <184591.patch.17819194f7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184591#discussion_r939659797
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorSha256 = "sha256-oxCZ4+E3kffHr8ca9BKCSYcSWQ8jwpzrFs0fvCvZyJE=";
> +  proxyVendor = true;
> +
> +  # Network required
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "feature-packed proxy & relay utility optimized for lossy, unstable connections";

```suggestion
    description = "A feature-packed proxy & relay utility";
```
