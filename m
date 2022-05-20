From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heisenbridge: 1.12.0 -> 1.13.0
Date: Fri, 20 May 2022 07:32:13 +0000
Message-ID: <173639.rc877830368@nixpkgs.nixlore.dev>
In-Reply-To: <173639.rc877558888@nixpkgs.nixlore.dev>
References: <173639@nixpkgs.nixlore.dev> <173639.rc877558888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173639#discussion_r877830368
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/heisenbridge/default.nix b/pkgs/servers/heisenbridge/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +  version = "1.13.0";
>  
>    src = fetchFromGitHub {
>      owner = "hifi";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-10y0sWpOLbjbGBpOjr1/tJrhcOsCwcm2sSO5kHfmJZA=";
> +    rev = "refs/tags/v${version}";

I think this is caused by https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8
