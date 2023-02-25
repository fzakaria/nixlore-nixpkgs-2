From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: 2.3.0 -> 3.0.18
Date: Sat, 25 Feb 2023 00:42:21 +0000
Message-ID: <218025.rc1117830515@nixpkgs.nixlore.dev>
In-Reply-To: <218025.rc1117686904@nixpkgs.nixlore.dev>
References: <218025@nixpkgs.nixlore.dev> <218025.rc1117686904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218025#discussion_r1117830515
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -2,44 +2,51 @@
> [...]
>    meta = with lib; {
>      homepage = "https://github.com/ProtonMail/proton-bridge";
> -    changelog = "https://github.com/ProtonMail/proton-bridge/blob/master/Changelog.md";
> +    changelog = "https://github.com/ProtonMail/proton-bridge/blob/${src.rev}/Changelog.md";
>      downloadPage = "https://github.com/ProtonMail/proton-bridge/releases";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ lightdiscord ];
> +    maintainers = with maintainers; [ lightdiscord mrfreezeex ];

sure
