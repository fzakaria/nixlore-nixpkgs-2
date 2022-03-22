From: "tboerger" <tboerger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ansible-doctor: init at 1.2.1
Date: Tue, 22 Mar 2022 17:56:31 +0000
Message-ID: <165289.rc832468058@nixpkgs.nixlore.dev>
In-Reply-To: <165289.rc832461311@nixpkgs.nixlore.dev>
References: <165289@nixpkgs.nixlore.dev> <165289.rc832461311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165289#discussion_r832468058
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-doctor/default.nix b/pkgs/development/python-modules/ansible-doctor/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    environs
> +    jsonschema
> +    appdirs
> +    ruamel-yaml
> +    anyconfig
> +    nested-lookup
> +  ];
> +

Upstream is executing poetry run ansible-doctor --help as a test. Does it make sense to do that here as well?
