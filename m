From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 17 Feb 2023 13:59:11 +0000
Message-ID: <209192.rc1109849117@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1109568796@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1109568796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1109849117
X-GitHub-Login: lucasew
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

Actually, no.

But it works.
