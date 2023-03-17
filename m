From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] KDE Gear: 22.12 -> 23.04
Date: Fri, 17 Mar 2023 23:46:17 +0000
Message-ID: <221733.rc1140830376@nixpkgs.nixlore.dev>
In-Reply-To: <221733.patch.eab21608dee6@nixpkgs.nixlore.dev>
References: <221733@nixpkgs.nixlore.dev> <221733.patch.eab21608dee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221733#discussion_r1140830376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kde-inotify-survey.nix b/pkgs/applications/kde/kde-inotify-survey.nix
> @@ -0,0 +1,15 @@
> [...]
> +  pname = "kde-inotify-survey";
> +  meta = {
> +    description = "Tooling for monitoring inotify limits and informing the user when they have been or about to be reached";
> +    homepage = "https://invent.kde.org/system/kde-inotify-survey";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = [];
> +  };
> +  nativeBuildInputs = [ extra-cmake-modules ];

Please move meta to the end
