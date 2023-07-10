From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugrep: 3.12.1 -> 3.12.2
Date: Mon, 10 Jul 2023 23:09:31 +0000
Message-ID: <242602.rc1258995295@nixpkgs.nixlore.dev>
In-Reply-To: <242602.rc1258285812@nixpkgs.nixlore.dev>
References: <242602@nixpkgs.nixlore.dev> <242602.rc1258285812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242602#discussion_r1258995295
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
> @@ -9,15 +9,15 @@
> [...]
> +  version = "3.12.2";
>  
>    src = fetchFromGitHub {
>      owner = "Genivia";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-kpLzv8nHye1XStHABmZHXQ2Gn+g06BFeN3u47bkKbzU=";
> +    repo = finalAttrs.pname;

Done. Thanks!
