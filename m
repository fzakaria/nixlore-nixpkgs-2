From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (nixos/system/boot): make stage-2 respect `boot.initrd.verbose` flag
Date: Sat, 22 Jan 2022 17:51:31 +0000
Message-ID: <155622.c1019321961@nixpkgs.nixlore.dev>
In-Reply-To: <155622@nixpkgs.nixlore.dev>
References: <155622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155622#issuecomment-1019321961
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but only for the tests. In the mean time I'm still not sure if we
should re-use the boot.initrd.verbose flag or make a new flag (or have a
`boot.verbose` flag which sets the default for initrd and stage2?)

On Sat, 22 Jan 2022, 10:31 mainrs, ***@***.***> wrote:

> Blocked on #155730 <https://github.com/NixOS/nixpkgs/pull/155730> (afaik)
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/155622#issuecomment-1019128810>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABV7PJ3NWM5MELVC3XD7M2DUXJ2ONANCNFSM5MJZXJ7Q>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
