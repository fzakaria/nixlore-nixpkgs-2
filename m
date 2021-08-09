From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tubes: init at 0.2.0
Date: Mon, 09 Aug 2021 12:58:41 +0000
Message-ID: <132944.rc685169802@nixpkgs.nixlore.dev>
In-Reply-To: <132944.rc684617329@nixpkgs.nixlore.dev>
References: <132944@nixpkgs.nixlore.dev> <132944.rc684617329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132944#discussion_r685169802
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tubes/default.nix b/pkgs/development/python-modules/tubes/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256:0sg1gg2002h1xsgxigznr1zk1skwmhss72dzk6iysb9k9kdgymcd";
> +  };
> +
> +  propagatedBuildInputs = [ characteristic six twisted ];
> +
> +  checkInputs = [ twisted ];
> +

I guess it has something to do with python modules vs bin contents.  I can side-step it by using `python -m` though, I guess...
