From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Fri, 04 Feb 2022 16:47:08 +0000
Message-ID: <158034.c1030161564@nixpkgs.nixlore.dev>
In-Reply-To: <158034@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#issuecomment-1030161564
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing it in the module has the advantage that multiple wordlists can be set
and it will Just Work™️, even if they are set in multiple places.

On Fri, 4 Feb 2022, 17:44 OmnipotentEntity, ***@***.***>
wrote:

> Maybe we could even merge multiple lists? If they are just simple lists of
> words, I don't see why we couldn't
>
> I would imagine it would be better to handle that particular task outside
> of this module (through another derivation) and then just reference that
> derivation using the module.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/158034#issuecomment-1030159040>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ABV7PJ4ZGT4HNKH3JU4EN5LUZP65ZANCNFSM5NP5JJNQ>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
