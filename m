From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb2: init at v2.0.2
Date: Sun, 22 Nov 2020 00:20:51 +0000
Message-ID: <104484.rc528260735@nixpkgs.nixlore.dev>
In-Reply-To: <104484.rc528204529@nixpkgs.nixlore.dev>
References: <104484@nixpkgs.nixlore.dev> <104484.rc528204529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104484#discussion_r528260735
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    leaveDotGit = true;
> +  };
> +
> +  ui = mkYarnPackage {
> +    src = src;
> +    packageJSON = "${src}/ui/package.json";
> +    yarnLock = "${src}/ui/yarn.lock";
> +    extraBuildInputs = [ git ];

Removed.
