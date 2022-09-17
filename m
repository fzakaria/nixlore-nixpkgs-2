From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solaar: 1.1.4 -> 1.1.5
Date: Sat, 17 Sep 2022 12:56:40 +0000
Message-ID: <191319.rc973583239@nixpkgs.nixlore.dev>
In-Reply-To: <191319.rc972307219@nixpkgs.nixlore.dev>
References: <191319@nixpkgs.nixlore.dev> <191319.rc972307219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191319#discussion_r973583239
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/solaar/default.nix b/pkgs/applications/misc/solaar/default.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "1.1.5";
>  
>    src = fetchFromGitHub {
>      owner = "pwr-Solaar";
>      repo = "Solaar";
> -    rev = version;
> -    hash = "sha256-nDfVF7g0M54DRpkH1rnZB8o+nCV4A6b1uKMOMRQ3GbI=";
> +    rev = "refs/tags/${version}";

See https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8
