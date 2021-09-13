From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 13 Sep 2021 13:56:07 +0000
Message-ID: <136924.rc707359613@nixpkgs.nixlore.dev>
In-Reply-To: <136924.rc706661694@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.rc706661694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r707359613
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ python3-application python3-gnutls python3-eventlib twisted zope_interface ];
> +
> +  buildInputs = [ ];
> +

Done.
