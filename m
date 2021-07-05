From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Mon, 05 Jul 2021 17:07:40 +0000
Message-ID: <129333.rc664056558@nixpkgs.nixlore.dev>
In-Reply-To: <129333.patch.268fe75b308d@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.patch.268fe75b308d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664056558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
> @@ -1,36 +1,43 @@
> [...]
> -    description = "Linux command-line client for ProtonVPN";
> -    homepage = "https://github.com/protonvpn/linux-cli";
> -    maintainers = with maintainers; [ jtcoolen jefflabonte shamilton ];
> +    description = "ProtonVPN Linux CLI";
> +    homepage = "https://github.com/ProtonVPN/linux-cli";
>      license = licenses.gpl3;
> -    platforms = platforms.linux;
> +    maintainers = [ ];

This needs to be set.
