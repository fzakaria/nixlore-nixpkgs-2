From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtail: 3.0.0-rc43 -> 3.0.0-rc46
Date: Sun, 23 May 2021 17:30:52 +0000
Message-ID: <123544.rc637577573@nixpkgs.nixlore.dev>
In-Reply-To: <123544.rc637448867@nixpkgs.nixlore.dev>
References: <123544@nixpkgs.nixlore.dev> <123544.rc637448867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123544#discussion_r637577573
X-GitHub-Login: bbigras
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

@glittershark Any reason you prefer stable nix hashes if the unstable ones work?

Note that I get unstable nix hashes when I use `nix-update` (which make updating a package painless for me) on my computer.
