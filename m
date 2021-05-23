From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtail: 3.0.0-rc43 -> 3.0.0-rc46
Date: Sun, 23 May 2021 15:09:25 +0000
Message-ID: <123544.rc637560341@nixpkgs.nixlore.dev>
In-Reply-To: <123544.rc637448867@nixpkgs.nixlore.dev>
References: <123544@nixpkgs.nixlore.dev> <123544.rc637448867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123544#discussion_r637560341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/mtail/default.nix b/pkgs/servers/monitoring/mtail/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "3.0.0-rc46";
>  
>    src = fetchFromGitHub {
>      owner = "google";
>      repo = "mtail";
>      rev = "v${version}";
> -    sha256 = "1lw7gz6fh3z7j4hin4q6y3wxxl4sgd4li1c0z60hmvfs671n6dg9";
> +    sha256 = "sha256-/PiwrXr/oG/euWDOqcXvKKvyvQbp11Ks8LjmmJjDtdU=";

Stable nix also understands them so it doesn't matter.
