From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-one-mono: 1.2.0 -> 1.2.1
Date: Tue, 13 Jun 2023 10:34:27 +0000
Message-ID: <237504.rc1227908968@nixpkgs.nixlore.dev>
In-Reply-To: <237504.patch.30dbe2195975@nixpkgs.nixlore.dev>
References: <237504@nixpkgs.nixlore.dev> <237504.patch.30dbe2195975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237504#discussion_r1227908968
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -2,16 +2,16 @@
> [...]
>        url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/otf.zip";
> -      sha256 = "sha256-VnXIaW77dRXvXB1Vr01xRQDMECltwzF/RMqGgAWnu5M=";
> +      sha256 = "sha256-RBJwIUkmAZIRaIEWUxFZlRMfFTUFdLbHCMRkagU0gU0=";
>       })
>      (fetchurl {
>        url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
> -      sha256 = "sha256-kaz0DePeO8nvKVonYJhs5f2+ps/5Xo5psjg1hoxzaiU=";
> +      sha256 = "sha256-DV/PT+P+GGq/ejS5cx5ENuCy+iiE32AMOirwuTCP3vY=";

```suggestion
      hash = "sha256-DV/PT+P+GGq/ejS5cx5ENuCy+iiE32AMOirwuTCP3vY=";
```
