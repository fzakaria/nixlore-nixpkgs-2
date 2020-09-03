From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python-keystoneclient: Init at 4.1.0 (+ all openstack dependencies)
Date: Thu, 03 Sep 2020 19:40:16 +0000
Message-ID: <96624.rc483212041@nixpkgs.nixlore.dev>
In-Reply-To: <96624.patch.b97349afd968@nixpkgs.nixlore.dev>
References: <96624@nixpkgs.nixlore.dev> <96624.patch.b97349afd968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96624#discussion_r483212041
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-keystoneclient/python-keystoneclient/default.nix b/pkgs/development/python-modules/python-keystoneclient/python-keystoneclient/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pyModuleDeps = [
> +    keystoneauth1
> +    oslo-config
> +    oslo-i18n
> +    oslo-serialization
> +    pbr
> +  ];
> +in

please just put on propagatedBuildInputs
