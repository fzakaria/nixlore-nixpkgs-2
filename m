From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.webdavclient3: init at 3.14.5
Date: Tue, 28 Jul 2020 13:00:31 +0000
Message-ID: <94070.rc461559924@nixpkgs.nixlore.dev>
In-Reply-To: <94070.patch.5a680ef6d718@nixpkgs.nixlore.dev>
References: <94070@nixpkgs.nixlore.dev> <94070.patch.5a680ef6d718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94070#discussion_r461559924
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webdavclient3/default.nix b/pkgs/development/python-modules/webdavclient3/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  # disable tests completely, as most of them fail due to urllib3 not being able to establish a http connection
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Easy to use WebDAV Client for Python 3.x";
> +    homepage = "https://github.com/ezhov-evgeny/webdav-client-python-3";
> +    license = [ licenses.mit ];

This should not be a list.
