From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiodiscover: init at 1.3.2
Date: Wed, 07 Apr 2021 00:04:29 +0000
Message-ID: <118176.rc608254046@nixpkgs.nixlore.dev>
In-Reply-To: <118176.rc605292266@nixpkgs.nixlore.dev>
References: <118176@nixpkgs.nixlore.dev> <118176.rc605292266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118176#discussion_r608254046
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async-dns/default.nix b/pkgs/development/python-modules/async-dns/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "gera2ld";
> +    repo = "async_dns";
> +    rev = "v${version}";
> +    sha256 = "0hrpjgbssvr95z9jdnmx853r6h6mih0w138hz301ll94mi8zpbsg";
> +  };
> +
> +  nativeBuildInputs = [
> +    # Switch to poetry-core, https://github.com/gera2ld/async_dns/pull/22

And add a remark to remove for async-dns>1.1.9
