From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.adguardhome: 0.5.1 -> 0.6.1
Date: Wed, 04 Jan 2023 21:08:19 +0000
Message-ID: <208932.rc1061884412@nixpkgs.nixlore.dev>
In-Reply-To: <208932.rc1061095130@nixpkgs.nixlore.dev>
References: <208932@nixpkgs.nixlore.dev> <208932.rc1061095130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208932#discussion_r1061884412
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adguardhome/default.nix b/pkgs/development/python-modules/adguardhome/default.nix
> @@ -12,15 +12,16 @@
> [...]
>    disabled = pythonOlder "3.8";
>  
>    src = fetchFromGitHub {
>      owner = "frenck";
>      repo = "python-${pname}";
> -    rev = "v${version}";
> -    sha256 = "sha256-HAgt52Bo2NOUkpr5xvWTcRyrLKpfcBDlVAZxgDNI7hY=";
> +    rev = "refs/tags/v${version}";

Because we want to prevent branch/tag confusion.
