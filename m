From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.10.1 -> 0.10.3
Date: Mon, 07 Nov 2022 07:04:02 +0000
Message-ID: <199915.rc1015062650@nixpkgs.nixlore.dev>
In-Reply-To: <199915.rc1014997526@nixpkgs.nixlore.dev>
References: <199915@nixpkgs.nixlore.dev> <199915.rc1014997526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199915#discussion_r1015062650
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
> @@ -31,16 +31,20 @@
> [...]
> +  version = "0.10.2";
>  
>    src = fetchFromGitHub {
>      owner = "Kethku";
>      repo = "neovide";
>      rev = version;
> -    sha256 = "sha256-PViSiK6+H79MLIOFe26cNqUZ6gZdqDC/S+ksTrbOm54=";
> +    postFetch = ''

Thanks, I updated the PR.
