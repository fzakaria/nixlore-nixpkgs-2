From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tremotesf: init at 2.4.0
Date: Sat, 20 May 2023 06:56:39 +0000
Message-ID: <232488.rc1199570434@nixpkgs.nixlore.dev>
In-Reply-To: <232488.rc1197570582@nixpkgs.nixlore.dev>
References: <232488@nixpkgs.nixlore.dev> <232488.rc1197570582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232488#discussion_r1199570434
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/tremotesf/default.nix b/pkgs/applications/networking/p2p/tremotesf/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  version = "2.3.0";
> +
> +  doCheck = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/equeim/tremotesf2/releases/download/${version}/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-/zRKPMdik4rDIoKL97zjJTfZ8iHmHTLXcDsWyjPBcJ8=";
> +  };

Done. I had to use fetchSubmodules which I missed originally.
