From: "selene57" <selene57@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levuaska-gtk-theme: init at 1.0
Date: Thu, 03 Feb 2022 05:15:24 +0000
Message-ID: <157654.rc798217778@nixpkgs.nixlore.dev>
In-Reply-To: <157654.rc797573587@nixpkgs.nixlore.dev>
References: <157654@nixpkgs.nixlore.dev> <157654.rc797573587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157654#discussion_r798217778
X-GitHub-Login: selene57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/levuaska-gtk-theme/default.nix b/pkgs/data/themes/levuaska-gtk-theme/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  '';
> +
> +  preferLocalBuild = true;
> +
> +  meta = with lib; {
> +    description = "A flat material dark gtk theme by saimoomedits inspired by owl4ce's fleon theme.";
> +    homepage = "https://github.com/saimoomedits/levuaska";
> +    license = licenses.gpl3;

I have amended the PR to change this to gpl3Plus (I was following the example of most of the other gtk theme packages, sorry). Thank you!
