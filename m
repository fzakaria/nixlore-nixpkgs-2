From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Wed, 22 Feb 2023 10:44:36 +0000
Message-ID: <209192.rc1114151422@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1109568796@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1109568796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1114151422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/default.nix b/pkgs/servers/monitoring/cockpit/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +    (lib.getBin libxslt)
> +    nodejs
> +    openssl
> +    pam
> +    pkg-config
> +    pythonWithGobject.python
> +    python3Packages.setuptools
> +    systemd

If you add ``strictDeps = true`` and it then breaks then it only works because strictDeps isn't the default yet.
