From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fanout: init at unstable-2023-07-21
Date: Fri, 21 Jul 2023 01:03:52 +0000
Message-ID: <244599.rc1270135177@nixpkgs.nixlore.dev>
In-Reply-To: <244599.patch.4c251b10d47c@nixpkgs.nixlore.dev>
References: <244599@nixpkgs.nixlore.dev> <244599.patch.4c251b10d47c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244599#discussion_r1270135177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fanout/default.nix b/pkgs/os-specific/linux/fanout/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    ./remove_udev.patch
> +  ];
> +
> +  hardeningDisable = [ "format" "pic" ];
> +
> +  nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
> +
> +  outputs = [ "out" ];

Isn't this the default?
