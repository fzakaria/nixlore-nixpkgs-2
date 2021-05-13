From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-motd: init at unstable-2021-05-15
Date: Thu, 13 May 2021 22:08:07 +0000
Message-ID: <122885.rc632134247@nixpkgs.nixlore.dev>
In-Reply-To: <122885.rc632102591@nixpkgs.nixlore.dev>
References: <122885@nixpkgs.nixlore.dev> <122885.rc632102591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122885#discussion_r632134247
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fancy-motd/default.nix b/pkgs/tools/system/fancy-motd/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fancy, colorful MOTD written in bash. Server status at a glance.";
> +    homepage = "https://github.com/bcyran/fancy-motd";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rhoriguchi ];
> +    platforms = platforms.linux;

surely you meant `mainProgram = ...`? this is already in the `meta` block
