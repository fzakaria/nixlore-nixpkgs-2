From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinstaller-hooks-contrib: init at 2023.1
Date: Thu, 06 Apr 2023 18:42:43 +0000
Message-ID: <224865.rc1160139374@nixpkgs.nixlore.dev>
In-Reply-To: <224865.patch.ace5513a0e14@nixpkgs.nixlore.dev>
References: <224865@nixpkgs.nixlore.dev> <224865.patch.ace5513a0e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224865#discussion_r1160139374
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix b/pkgs/development/python-modules/pyinstaller-hooks-contrib/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    setting up the environment. A package hook (there are several types of those) tells PyInstaller
> +    what to include in the final app - such as the data files and (hidden) imports mentioned above.
> +    This repository is a collection of hooks for many packages, and allows PyInstaller to work with these packages seamlessly.
> +    '';
> +    homepage = "https://github.com/pyinstaller/pyinstaller-hooks-contrib";
> +    downloadPage = "https://pypi.org/project/pyinstaller-hooks-contrib";
> +    license = with licenses; [ gpl2Plus asl20 ];
> +    maintainers = with maintainers; [ septem9er ];

Looks like you'll need to add yourself to the maintainer list.
