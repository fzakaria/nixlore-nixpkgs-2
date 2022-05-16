From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-keyboard-configurator: init at 1.0.0
Date: Mon, 16 May 2022 08:14:31 +0000
Message-ID: <173102.rc873445060@nixpkgs.nixlore.dev>
In-Reply-To: <173102.rc873379311@nixpkgs.nixlore.dev>
References: <173102@nixpkgs.nixlore.dev> <173102.rc873379311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173102#discussion_r873445060
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/system76-keyboard-configurator/default.nix b/pkgs/applications/misc/system76-keyboard-configurator/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  cargoSha256 = "sha256-/p2cVxOvWKkcVOYIR0N8tQSCniw+QhXhC+pus4NsQ8k=";
> +
> +  meta = with lib; {
> +    description = "Keyboard configuration application for System76 keyboards and laptops";
> +    homepage = "https://github.com/pop-os/keyboard-configurator";
> +    license = with licenses; [ gpl3Only ];

Makes sense, thanks for the clarification.
