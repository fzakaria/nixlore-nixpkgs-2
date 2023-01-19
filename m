From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yewtube: init at 2.9.0, replace mps-youtube
Date: Thu, 19 Jan 2023 14:38:44 +0000
Message-ID: <208214.rc1081358050@nixpkgs.nixlore.dev>
In-Reply-To: <208214.rc1064198478@nixpkgs.nixlore.dev>
References: <208214@nixpkgs.nixlore.dev> <208214.rc1064198478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208214#discussion_r1081358050
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyreadline/default.nix b/pkgs/development/python-modules/pyreadline/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    inherit pname version;
> +    extension = "zip";
> +    hash = "sha256-RTBZL8LoWyWxqfeWZEM9oJI3waJw5NeOpao6LHIp4tE=";
> +  };
> +
> +  # https://github.com/pyreadline/pyreadline/issues/74
> +  doCheck = false;
> +

Looks like pyreadline is not needed at all, I removed it

https://github.com/iamtalhaasghar/yewtube/pull/105
