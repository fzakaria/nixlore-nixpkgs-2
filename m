From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsp-plugins: 1.2.1 -> 1.2.2
Date: Thu, 28 Jul 2022 18:49:14 +0000
Message-ID: <180649.rc932568285@nixpkgs.nixlore.dev>
In-Reply-To: <180649.patch.926efe7d6950@nixpkgs.nixlore.dev>
References: <180649@nixpkgs.nixlore.dev> <180649.patch.926efe7d6950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180649#discussion_r932568285
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -5,11 +5,11 @@
> [...]
>    pname = "lsp-plugins";
> -  version = "1.2.1";
> +  version = "1.2.2";
>  
>    src = fetchurl {
>      url = "https://github.com/sadko4u/${pname}/releases/download/${version}/${pname}-src-${version}.tar.gz";
> -    sha256 = "sha256-wHibZJbrgy7t0z2rRDe1FUAG38BW/dR0JgoKVWYCn60=";
> +    sha256 = "0g1q31wkxb9w792ip9qlh0gvq8gz80c3ssi2zd3pzmp6ikk7k8wi";

```suggestion
    sha256 = "sha256-qIakDWNs8fQmlw/VHwTET2LmIvI+6I6zK88bmsWF4VI=";
```
