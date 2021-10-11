From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-debug-toolbar: init at 3.2.2
Date: Mon, 11 Oct 2021 18:51:09 +0000
Message-ID: <137662.rc726501890@nixpkgs.nixlore.dev>
In-Reply-To: <137662.patch.ffc27bb0db8b@nixpkgs.nixlore.dev>
References: <137662@nixpkgs.nixlore.dev> <137662.patch.ffc27bb0db8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137662#discussion_r726501890
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  meta = {
> +    description = "A configurable set of panels that display debug information about the current request/response";
> +    homepage = "https://github.com/jazzband/${pname}";
> +    changelog = "https://${pname}.readthedocs.io/en/latest/changes.html";
> +    platforms = lib.platforms.all;
> +    maintainers =  with lib.maintainers; [ yuu ];
> +    mainProgram = "${pname}";

What purpose does `mainProgram` serve, when there is no executable in the output? If there isn't any please remove it.
