From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird, thunderbird-bin: fix desktop item
Date: Sat, 12 Nov 2022 09:56:59 +0000
Message-ID: <198608.rc1020741076@nixpkgs.nixlore.dev>
In-Reply-To: <198608.rc1019636418@nixpkgs.nixlore.dev>
References: <198608@nixpkgs.nixlore.dev> <198608.rc1019636418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198608#discussion_r1020741076
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -166,38 +166,64 @@ let
> [...]
> +                "x-scheme-handler/mailto"
> +                "text/calendar"
> +                "text/x-vcard"
> +              ];
> +              actions = {
> +                profile-manager-window = {
> +                  name = "Profile Manager";
> +                  exec = "${launcherName} --ProfileManger";

Thanks.  This PR just copy&pasted the typo into another location :-)
https://github.com/NixOS/nixpkgs/pull/200823
