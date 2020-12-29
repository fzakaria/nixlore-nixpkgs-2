From: "InfinityGhost" <InfinityGhost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentabletdriver: init at 0.4.2/add module
Date: Tue, 29 Dec 2020 07:32:18 +0000
Message-ID: <107638.rc549599575@nixpkgs.nixlore.dev>
In-Reply-To: <107638.patch.29922fa77256@nixpkgs.nixlore.dev>
References: <107638@nixpkgs.nixlore.dev> <107638.patch.29922fa77256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107638#discussion_r549599575
X-GitHub-Login: InfinityGhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/opentabletdriver/default.nix b/pkgs/tools/X11/opentabletdriver/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +      exec = "otd-gui";
> +      icon = "otd";
> +      comment = meta.description;
> +      type = "Application";
> +      categories = "Utility;";
> +    }}/share/applications/* $out/share/applications
> +
> +    # TODO: Ideally this should be build from InfinityGhost/OpenTabletDriver-udev instead

Should be changed to [`OpenTabletDriver/OpenTabletDriver-udev`](https://github.com/OpenTabletDriver/OpenTabletDriver-udev) since I transferred that repo to the organization.
