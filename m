From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pyarrow: enable more dependencies
Date: Thu, 17 Feb 2022 16:23:38 +0000
Message-ID: <160465.rc809233708@nixpkgs.nixlore.dev>
In-Reply-To: <160465.rc809233512@nixpkgs.nixlore.dev>
References: <160465@nixpkgs.nixlore.dev> <160465.rc809233512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160465#discussion_r809233708
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -75,3 +112,5 @@ buildPythonPackage rec {
>      maintainers = with maintainers; [ veprbl cpcloud ];
>    };
>  }
> +
> +

looks like some newlines were added
