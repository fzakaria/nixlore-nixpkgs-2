From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-active-window-control: init at 1.1.0
Date: Fri, 04 Nov 2022 06:45:27 +0000
Message-ID: <198347.rc1013673541@nixpkgs.nixlore.dev>
In-Reply-To: <198347.patch.0e15afebae89@nixpkgs.nixlore.dev>
References: <198347@nixpkgs.nixlore.dev> <198347.patch.0e15afebae89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198347#discussion_r1013673541
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-active-window-control/default.nix b/pkgs/applications/misc/plasma-active-window-control/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [cmake extra-cmake-modules];
> +
> +  meta = with lib; {
> +    description = "Active Window Control applet for the Plasma Desktop ";
> +    homepage = "https://invent.kde.org/plasma/plasma-active-window-control";
> +    license = licenses.gpl2Only or licenses.gpl3Only;

This does not do what you want. I also don't see a specific license there?
