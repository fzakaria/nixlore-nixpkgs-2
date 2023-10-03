From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Tue, 03 Oct 2023 09:54:34 +0000
Message-ID: <254772.rc1343835093@nixpkgs.nixlore.dev>
In-Reply-To: <254772.rc1342873583@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev> <254772.rc1342873583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#discussion_r1343835093
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/default.nix b/pkgs/applications/window-managers/i3/bumblebee-status/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    # Make themes available for bumblebee-status to detect them
> +    cp -r ./themes $out/${python3.sitePackages}
> +  '';
> +
> +  meta = with lib; {
> +    description = "bumblebee-status is a modular, theme-able status line generator for the i3 window manager.";
> +    homepage = "https://bumblebee-status.readthedocs.io/";

Sure, thanks for the pointer!
