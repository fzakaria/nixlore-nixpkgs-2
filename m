From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayest-workstyle: init at 1.3.0
Date: Wed, 31 Aug 2022 12:43:07 +0000
Message-ID: <188994.rc959536793@nixpkgs.nixlore.dev>
In-Reply-To: <188994.rc959450804@nixpkgs.nixlore.dev>
References: <188994@nixpkgs.nixlore.dev> <188994.rc959450804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188994#discussion_r959536793
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/swayest-workstyle.nix b/pkgs/applications/window-managers/sway/swayest-workstyle.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false; # No tests
> +
> +  meta = with lib; {
> +    description = "Map sway workspace names to icons defined depending on the windows inside of the workspace";
> +    homepage = "https://github.com/Lyr-7D1h/swayest_workstyle";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ miangraham ];

neat, accidentally checked out a 2 month old `nixos-unstable`
