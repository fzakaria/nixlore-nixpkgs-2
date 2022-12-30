From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webfontkitgenerator: init at 1.0.3
Date: Fri, 30 Dec 2022 22:25:28 +0000
Message-ID: <208409.rc1059535708@nixpkgs.nixlore.dev>
In-Reply-To: <208409.patch.8b9b0f56b3e7@nixpkgs.nixlore.dev>
References: <208409@nixpkgs.nixlore.dev> <208409.patch.8b9b0f56b3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208409#discussion_r1059535708
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/webfontkitgenerator/default.nix b/pkgs/applications/misc/webfontkitgenerator/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pkg-config
> +    gettext
> +    wrapGAppsHook
> +    desktop-file-utils
> +    (python3.withPackages (ps: with ps; [
> +      fonttools
> +      pygobject3
> +    ]))

Likely a runtime dependency.
