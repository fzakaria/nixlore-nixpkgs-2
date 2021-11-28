From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxnet: 1.6.0 -> 1.8.0, enable on darwin
Date: Sun, 28 Nov 2021 14:12:24 +0000
Message-ID: <147648.rc757902853@nixpkgs.nixlore.dev>
In-Reply-To: <147648.patch.51bf0090634d@nixpkgs.nixlore.dev>
References: <147648@nixpkgs.nixlore.dev> <147648.patch.51bf0090634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147648#discussion_r757902853
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -8,18 +8,35 @@ assert cudnnSupport -> cudaSupport;
> [...]
> -  version = "1.6.0";
> +  version = "1.8.0";
>  
>    src = fetchurl {
> -    url = "https://github.com/apache/incubator-mxnet/releases/download/${version}/apache-mxnet-src-${version}-incubating.tar.gz";
> +    name = "apache-mxnet-src-${version}-incubating.tar.gz";
> +    url = "http://www.apache.org/dyn/closer.lua?filename=incubator/mxnet/${version}/apache-mxnet-src-${version}-incubating.tar.gz&action=download";
>      sha256 = "1vvdb7pfh63kb9fzs6gqp95q550a3ck4cj9mqxlk9wwhkh30dsq1";

Shouldn't this hash change :thinking: ?
