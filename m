From: "septem9er" <septem9er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyinstaller-hooks-contrib: init at 2023.1
Date: Thu, 06 Apr 2023 19:19:01 +0000
Message-ID: <224865.rc1160167671@nixpkgs.nixlore.dev>
In-Reply-To: <224865.rc1160139374@nixpkgs.nixlore.dev>
References: <224865@nixpkgs.nixlore.dev> <224865.rc1160139374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224865#discussion_r1160167671
X-GitHub-Login: septem9er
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

As mentioned above, I did that in my other open issue: #224856

Should I add that commit here as well?
