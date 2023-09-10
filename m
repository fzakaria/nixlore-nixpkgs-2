From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-yate: init at 0.4.1
Date: Sun, 10 Sep 2023 14:10:36 +0000
Message-ID: <254410.rc1320777701@nixpkgs.nixlore.dev>
In-Reply-To: <254410.patch.94d364b42919@nixpkgs.nixlore.dev>
References: <254410@nixpkgs.nixlore.dev> <254410.patch.94d364b42919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254410#discussion_r1320777701
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-yate/default.nix b/pkgs/development/python-modules/python-yate/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "eventphone";
> +    repo = "python-yate";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-AdnlNsEOFuzuGTBmfV9zKyv2iFHEJ4eLMrC6SHHf7m0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    aiohttp

`aiohttp` does not seem to be a required depencency? https://github.com/eventphone/python-yate/blob/e58fb6f083386e9089e977f404f2e466c3e6cd4f/setup.py#L29
