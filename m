From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonschema: 3.2.0 -> 4.2.1
Date: Tue, 09 Nov 2021 11:06:59 +0000
Message-ID: <144982.rc745511470@nixpkgs.nixlore.dev>
In-Reply-To: <144982.rc744280457@nixpkgs.nixlore.dev>
References: <144982@nixpkgs.nixlore.dev> <144982.rc744280457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144982#discussion_r745511470
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema/default.nix b/pkgs/development/python-modules/jsonschema/default.nix
> @@ -1,28 +1,42 @@
> [...]
> +
> +  checkInputs = [
> +    nose
> +    pyperf
> +  ];
>  
>    # zope namespace collides on py27
>    doCheck = !isPy27;

Done.
