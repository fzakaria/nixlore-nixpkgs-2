From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-ipmi: init at 0.5.1
Date: Wed, 30 Jun 2021 02:40:28 +0000
Message-ID: <128559.rc661088514@nixpkgs.nixlore.dev>
In-Reply-To: <128559.rc661069293@nixpkgs.nixlore.dev>
References: <128559@nixpkgs.nixlore.dev> <128559.rc661069293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128559#discussion_r661088514
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ipmi/default.nix b/pkgs/development/python-modules/python-ipmi/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  propagatedBuildInputs = [
> +    future
> +  ];
> +
> +  checkInputs = [
> +    mock
> +    nose
> +    pytestCheckHook

if it imports nose, it could use both
