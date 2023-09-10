From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-yate: init at 0.4.1
Date: Sun, 10 Sep 2023 14:20:26 +0000
Message-ID: <254410.rc1320779249@nixpkgs.nixlore.dev>
In-Reply-To: <254410.rc1320777701@nixpkgs.nixlore.dev>
References: <254410@nixpkgs.nixlore.dev> <254410.rc1320777701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254410#discussion_r1320779249
X-GitHub-Login: fabaff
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

Looks like that upstream [missed to mention](https://github.com/eventphone/python-yate/blob/master/yate/callgen.py#L7) it.

https://github.com/eventphone/python-yate/pull/14
