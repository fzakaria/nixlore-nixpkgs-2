From: "dmrauh" <dmrauh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.webdavclient3: init at 3.14.5
Date: Tue, 28 Jul 2020 13:40:58 +0000
Message-ID: <94070.rc461588196@nixpkgs.nixlore.dev>
In-Reply-To: <94070.rc461558682@nixpkgs.nixlore.dev>
References: <94070@nixpkgs.nixlore.dev> <94070.rc461558682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94070#discussion_r461588196
X-GitHub-Login: dmrauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webdavclient3/default.nix b/pkgs/development/python-modules/webdavclient3/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [ dateutil lxml requests ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +
> +  # disable tests completely, as most of them fail due to urllib3 not being able to establish a http connection
> +  doCheck = false;
> +

Thanks for reviewing! I didn't know that.
