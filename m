From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Tue, 21 Sep 2021 09:30:49 +0000
Message-ID: <137247.rc712865445@nixpkgs.nixlore.dev>
In-Reply-To: <137247.rc711911973@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev> <137247.rc711911973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#discussion_r712865445
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bitmask-vpn/default.nix b/pkgs/tools/networking/bitmask-vpn/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      The <literal>${provider}-vpn</literal> executable should appear
> +      in your desktop manager's XDG menu or could be launch in a terminal
> +      to get an execution log. A new icon should then appear in your systray
> +      to control the VPN and configure some options.
> +    '';
> +    homepage = "https://bitmask.net";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ julm ];

Perhaps we can add a comment on top with the following
`# darwin requires macos sdk 10.13`
