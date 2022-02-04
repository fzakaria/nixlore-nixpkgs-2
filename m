From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Fri, 04 Feb 2022 23:04:06 +0000
Message-ID: <158025.c1030417134@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1030417134
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I use configuration.nix

On Fri, 4 Feb 2022, 22:27 Michael Weiss, ***@***.***> wrote:

> I cannot reproduce this (tested via commit 554d2d8
> <https://github.com/NixOS/nixpkgs/commit/554d2d8aa25b6e583575459c297ec23750adb6cb>
> / nixos-unstable). Maybe it is related to Home Manager? It seems like you
> install Swaylock via NixOS but Sway via Home Manager? That should be fine
> but maybe there are some impurities (we usually have those mainly through
> /run/opengl-driver/ though but it could theoretically cause unrelated
> issues).
>
> On an unrelated note: IMO Home Manager users should set programs.sway.enable
> = true; (the rest can still be configured through Home Manager).
> Unfortunately that probably still isn't documented (IIRC I requested that
> once)...
>
> @Synthetica9 <https://github.com/Synthetica9> are you by any chance using
> that Home Manager approach too?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1030362760>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABV7PJYKGRYR42B67CPNUB3UZRAFTANCNFSM5NPZCDIA>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
