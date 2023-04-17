From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacup: init at 1.1.0
Date: Mon, 17 Apr 2023 18:54:56 +0000
Message-ID: <224420.rc1169157927@nixpkgs.nixlore.dev>
In-Reply-To: <224420.rc1163840140@nixpkgs.nixlore.dev>
References: <224420@nixpkgs.nixlore.dev> <224420.rc1163840140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224420#discussion_r1169157927
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pacup/default.nix b/pkgs/development/python-modules/pacup/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  # Fails because of impurities (network, git etc etc)
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Help maintainers update pacscripts";
> +    longDescription = "Pacup (Pacscript Updater) is a maintainer helper tool to help maintainers update their pacscripts. It semi-automates the tedious task of updating pacscripts, and aims to make it a fun process for the maintainer!";

It's the longDescription
