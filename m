From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlykey-agent: init at 1.0.2
Date: Sat, 21 Aug 2021 17:39:02 +0000
Message-ID: <134764.rc693381417@nixpkgs.nixlore.dev>
In-Reply-To: <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
References: <134764@nixpkgs.nixlore.dev> <134764.patch.8b8cd493ef8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134764#discussion_r693381417
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libagent/default.nix b/pkgs/development/python-modules/libagent/default.nix
> @@ -2,6 +2,8 @@
>    unidecode, mock, pytest , backports-shutil-which, configargparse,
>    python-daemon, pymsgbox }:
>  
> +# XXX: when changing this package, please test the package onlykey-agent.
> +

this wouldn't be necessary if a separate package
