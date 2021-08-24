From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Tue, 24 Aug 2021 21:59:30 +0000
Message-ID: <135601.rc695246223@nixpkgs.nixlore.dev>
In-Reply-To: <135601.r737727786@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.r737727786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r695246223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server-bin/default.nix b/pkgs/servers/code-server-bin/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "code-server-bin";
> +  version = "3.11.1";
> +  commit = "1sb5ar3wh3a7c97vj63khdfv0p7inymim5xc8jfxb5i1b1whnjyk";
> +
> +  src = pkgs.fetchurl {
> +    url =
> +      "https://github.com/cdr/code-server/releases/download/v${version}/code-server-${version}-linux-amd64.tar.gz";
> +    sha256 = "${commit}";

```suggestion

  src = pkgs.fetchurl {
    url = "https://github.com/cdr/code-server/releases/download/v${version}/code-server-${version}-linux-amd64.tar.gz";
    sha256 = "1sb5ar3wh3a7c97vj63khdfv0p7inymim5xc8jfxb5i1b1whnjyk";
```
