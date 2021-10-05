From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siesta 4.1-b3 -> 4.1.5
Date: Tue, 05 Oct 2021 16:46:23 +0000
Message-ID: <140629.rc722426423@nixpkgs.nixlore.dev>
In-Reply-To: <140629.patch.fe36d93cea36@nixpkgs.nixlore.dev>
References: <140629@nixpkgs.nixlore.dev> <140629.patch.fe36d93cea36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140629#discussion_r722426423
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/siesta/default.nix b/pkgs/applications/science/chemistry/siesta/default.nix
> @@ -4,13 +4,13 @@
> [...]
>    pname = "siesta";
>  
>    src = fetchurl {
> -    url = "https://launchpad.net/siesta/4.1/4.1-b3/+download/siesta-4.1-b3.tar.gz";
> -    sha256 = "1450jsxj5aifa0b5fcg7mxxq242fvqnp4zxpgzgbkdp99vrp06gm";
> +    url = "https://gitlab.com/siesta-project/siesta/-/archive/v${version}/siesta-v${version}.tar.gz";
> +    sha256 = "11qjfwwjmpplnbnkjkhbb083snnh3kqiz8kh788v4fmi6vaalzi8";
>    };

use fetchFromGitLab instead
