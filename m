From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zprint: init at 1.1.2
Date: Sat, 15 May 2021 20:57:05 +0000
Message-ID: <123150.rc633005243@nixpkgs.nixlore.dev>
In-Reply-To: <123150.patch.eacbb570cd0e@nixpkgs.nixlore.dev>
References: <123150@nixpkgs.nixlore.dev> <123150.patch.eacbb570cd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123150#discussion_r633005243
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zprint/default.nix b/pkgs/development/tools/zprint/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "zprint";
> +  version = "1.1.2";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/kkinnear/${pname}/releases/download/${version}/${pname}-filter-${version}";
> +    sha256 = "1wh8jyj7alfa6h0cycfwffki83wqb5d5x0p7kvgdkhl7jx7isrwj";
> +  };

use fetchFromGitHub instead
And I think compiling the archive, based on the source code, is better than downloading it and then running some command on it. But someone else should confirm that
