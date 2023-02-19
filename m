From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overleaf: init at 4.2 & nixos/overleaf: init
Date: Sun, 19 Feb 2023 00:09:02 +0000
Message-ID: <216889.rc1111127742@nixpkgs.nixlore.dev>
In-Reply-To: <216889@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889#discussion_r1111127742
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/overleaf/default.nix b/pkgs/servers/overleaf/default.nix
> @@ -0,0 +1,145 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A web-based collaborative LaTeX editor";
> +    homepage = "https://github.com/overleaf/overleaf";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ camillemndn julienmalka ];
> +    platforms = platforms.all;

it's lower-bound by nodejs I think :P
