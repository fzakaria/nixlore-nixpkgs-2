From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacnet-stack: init at 1.0.0
Date: Fri, 04 Sep 2020 20:11:05 +0000
Message-ID: <96872.rc483825414@nixpkgs.nixlore.dev>
In-Reply-To: <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
References: <96872@nixpkgs.nixlore.dev> <96872.patch.c186a9d59f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96872#discussion_r483825414
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bacnet-stack/default.nix b/pkgs/tools/networking/bacnet-stack/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  name = "bacnet-stack";
> +  version = "2019-04-14";
> +
> +  src = fetchgit {
> +    url = "https://github.com/stargieg/bacnet-stack.git";
> +    rev = "56034b7b11f53efba749a162447a71d10b6fcc3a";
> +    sha256 = "0h4vba24yc5knyyc2gh2mj5vbf9897q3wrbp7958pi7pnx4l1l7n";
> +  };

use `fetchFromGitHub`
