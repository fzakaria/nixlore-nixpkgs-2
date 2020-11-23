From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Mon, 23 Nov 2020 19:02:14 +0000
Message-ID: <104694.c732362038@nixpkgs.nixlore.dev>
In-Reply-To: <104694@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-732362038
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no longer actively using Kivy so I'm passing on this one... good luck
though!

On Mon, Nov 23, 2020 at 7:54 PM Luke Granger-Brown <notifications@github.com>
wrote:

> I think you want pkg-config, not pkgconfig in nativeBuildInputs?)
>
> pkgconfig is an alias of pkg-config and the later is preferred.
>
> I think one of the reasons for that is there's a separate Python module
> called "pkgconfig" which, err, does something different (so in the
> python-modules directory you end up with that instead, which doesn't work)
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-732357399>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABWUWKCLCDKJMFANP5UQE3SRKVSHANCNFSM4T72HP3Q>
> .[image: Web Bug from
> https://github.com/notifications/beacon/AABWUWIYSIDC7WIL5XF6FUTSRKVSHA5CNFSM4T72HP32YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOFOTOGFY.gif]
> [ { "@context": "http://schema.org", "@type": "EmailMessage",
> "potentialAction": { "@type": "ViewAction", "target": "
> https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-732357399",
> "url": "
> https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-732357399",
> "name": "View Pull Request" }, "description": "View this Pull Request on
> GitHub", "publisher": { "@type": "Organization", "name": "GitHub", "url": "
> https://github.com" } } ]

--
Klaas van Schelven
+31 6 811 599 10
