From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stratis-cli: init at 3.2.0
Date: Tue, 23 Aug 2022 18:25:01 +0000
Message-ID: <186940.rc952977427@nixpkgs.nixlore.dev>
In-Reply-To: <186940.patch.7398c337c9ce@nixpkgs.nixlore.dev>
References: <186940@nixpkgs.nixlore.dev> <186940.patch.7398c337c9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186940#discussion_r952977427
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/stratis-cli/default.nix b/pkgs/tools/filesystems/stratis-cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    python-dateutil
> +    wcwidth
> +    justbytes
> +    dbus-client-gen
> +    dbus-python-client-gen
> +    packaging
> +  ];
> +

It would be good to enforce testing by adding `ceckInputs = [ pytestCheckHook ]` if possible
