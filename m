From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truvari: 2.0.2 -> 2.1.1
Date: Tue, 15 Jun 2021 19:56:23 +0000
Message-ID: <126839.rc652107600@nixpkgs.nixlore.dev>
In-Reply-To: <126839.patch.01c3d13a359a@nixpkgs.nixlore.dev>
References: <126839@nixpkgs.nixlore.dev> <126839.patch.01c3d13a359a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126839#discussion_r652107600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
> @@ -5,15 +5,20 @@
> [...]
> +  version = "2.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "spiralgenetics";
>      repo = "truvari";
>      rev = "v${version}";
> -    sha256 = "0lp1wnldjv92k4ncga1h0icb0dpjsrx427vggg40x04a7kp9lwx0";
> +    sha256 = "sha256:14nsdbj063qm175xxixs34cihvsiskc9gym8pg7gbwsh13k5a00h";

```suggestion
    sha256 = "14nsdbj063qm175xxixs34cihvsiskc9gym8pg7gbwsh13k5a00h";
```
