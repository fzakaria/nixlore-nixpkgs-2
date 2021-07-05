From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui, protonvpn-cli: init at 1.0.1, 3.7.2
Date: Mon, 05 Jul 2021 17:07:32 +0000
Message-ID: <129333.rc664056489@nixpkgs.nixlore.dev>
In-Reply-To: <129333.r699336811@nixpkgs.nixlore.dev>
References: <129333@nixpkgs.nixlore.dev> <129333.r699336811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129333#discussion_r664056489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-community-cli/default.nix b/pkgs/applications/networking/protonvpn-community-cli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # No tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Linux command-line client for ProtonVPN";
> +    homepage = "https://github.com/ProtonVPN/linux-cli-community";
> +    maintainers = with maintainers; [ jtcoolen jefflabonte shamilton ];
> +    license = licenses.gpl3;

Do you know if the license is gpl3Only or gpl3Plus?
