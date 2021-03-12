From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fioctl: init at v0.14.1
Date: Fri, 12 Mar 2021 18:11:06 +0000
Message-ID: <115885.rc593365854@nixpkgs.nixlore.dev>
In-Reply-To: <115885.rc592692246@nixpkgs.nixlore.dev>
References: <115885@nixpkgs.nixlore.dev> <115885.rc592692246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115885#discussion_r593365854
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fioctl/default.nix b/pkgs/tools/admin/fioctl/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A simple CLI to manage your Foundries Factory ";
> +    homepage = https://github.com/foundriesio/fioctl;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ nixinator matthewcroughan ];
> +    platforms = platforms.linux ++ platforms.darwin;

https://nixos.org/manual/nixpkgs/stable/#ssec-go-modules

This documentation suggests setting of `platforms =` with buildGoModule. Should we update the manual to reflect this?
