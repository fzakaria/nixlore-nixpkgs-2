From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyedropper: 0.2.0 -> 0.3.1
Date: Sat, 24 Sep 2022 13:12:45 +0000
Message-ID: <192387.rc979242674@nixpkgs.nixlore.dev>
In-Reply-To: <192387.rc979227815@nixpkgs.nixlore.dev>
References: <192387@nixpkgs.nixlore.dev> <192387.rc979227815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192387#discussion_r979242674
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eyedropper/default.nix b/pkgs/applications/graphics/eyedropper/default.nix
> @@ -15,19 +15,19 @@
> [...]
> +  version = "0.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "FineFindus";
>      repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-xyvnnWts+VuUFlV/o1cGOM7482ReiHVsn+AfdExYBTM=";
> +    rev = "${version}";

Done.
