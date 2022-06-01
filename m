From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2022.5.5 -> 2022.6.0
Date: Wed, 01 Jun 2022 20:04:31 +0000
Message-ID: <175759.rc887252776@nixpkgs.nixlore.dev>
In-Reply-To: <175759.patch.654ae85a585b@nixpkgs.nixlore.dev>
References: <175759@nixpkgs.nixlore.dev> <175759.patch.654ae85a585b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175759#discussion_r887252776
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1187,6 +1205,8 @@
>      "ialarm" = ps: with ps; [
>        pyialarm
>      ];
> +    "ialarm_xr" = ps: with ps; [
> +    ]; # missing inputs: pyialarmxr

#175816
