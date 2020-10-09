From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Fri, 09 Oct 2020 10:23:17 +0000
Message-ID: <98917.rc502333443@nixpkgs.nixlore.dev>
In-Reply-To: <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.patch.85c15c4ccbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r502333443
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "The Klipper 3D printer firmware";
> +    homepage = "https://github.com/KevinOConnor/klipper";
> +    maintainers = with maintainers; [ lovesegfault ];
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
