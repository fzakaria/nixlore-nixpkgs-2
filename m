From: "swdunlop" <swdunlop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] nats-server: add patch for CVE-2022-24450
Date: Sun, 20 Feb 2022 18:26:13 +0000
Message-ID: <160521.c1046294635@nixpkgs.nixlore.dev>
In-Reply-To: <160521@nixpkgs.nixlore.dev>
References: <160521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160521#issuecomment-1046294635
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very true; in our deployments of NATS (and most of our other
dependencies), we overlay the source and version routinely, pulling out the
overlays at the next NixOS version.

On Sun, Feb 20, 2022 at 10:14 AM Martin Weinelt ***@***.***>
wrote:

> With nixos offering such an easy and reliable way for users to pick up
> changes from unstable, be it a package or a module, patching is the right
> approach to managing the stable release. Thanks everyone!
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/160521#issuecomment-1046292789>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA5K7DRXWDIBWW4IIA5QBTU4EVRPANCNFSM5OWGLVVA>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
