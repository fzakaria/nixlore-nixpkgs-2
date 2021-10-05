From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] taler-exchange: 0.8.1 -> 0.8.5 and taler-merchant: 0.8.0 -> 0.8.3
Date: Tue, 05 Oct 2021 08:35:26 +0000
Message-ID: <140477.rc722013962@nixpkgs.nixlore.dev>
In-Reply-To: <140477.patch.16afe53ae9ef@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev> <140477.patch.16afe53ae9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477#discussion_r722013962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
> @@ -1,57 +1,103 @@
> [...]
> +  taler-exchange = stdenv.mkDerivation rec {
>      pname = "taler-exchange";
> -    version = "0.8.1";
> -    sha256 = "sha256-MPt3n1JXd0Y89b1qCuF6YxptSr7henfYp97JTq1Z+x4=";
> -  } {
> +    version = "0.8.5";
> +    src = fetchurl {
> +      url = "http://ftp.gnu.org/gnu/taler/${pname}-${version}.tar.gz";

```suggestion
      url = "https://ftp.gnu.org/gnu/taler/${pname}-${version}.tar.gz";
```
