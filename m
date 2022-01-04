From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.1.11 -> 3.4.3
Date: Tue, 04 Jan 2022 00:33:46 +0000
Message-ID: <152702.rc777767541@nixpkgs.nixlore.dev>
In-Reply-To: <152702.patch.6a923a042731@nixpkgs.nixlore.dev>
References: <152702@nixpkgs.nixlore.dev> <152702.patch.6a923a042731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152702#discussion_r777767541
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/default.nix
> @@ -63,10 +65,12 @@ let
>        cxxStandard = "17";
>      };
>    };
> +

Maybe we can add a comment here:
`Aarch64 default gcc9 will cause ICE. For reference #108305`
