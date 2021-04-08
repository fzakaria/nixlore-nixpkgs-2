From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.5.1 -> 1.6.0
Date: Thu, 08 Apr 2021 07:13:57 +0000
Message-ID: <118780.c815513192@nixpkgs.nixlore.dev>
In-Reply-To: <118780@nixpkgs.nixlore.dev>
References: <118780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118780#issuecomment-815513192
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Duplicate of #116544
> […](#)
> On Thu, 8 Apr 2021, 09:05 wahjava, ***@***.***> wrote: When building, it didn't complain about me needing to change the sha256, so I'm not sure how to get the right value? You need to set sha256 to lib.fakeSha256, then it will try to fetch again, and display the checksum mismatch error along with right checksum which you can then replace. — You are receiving this because your review was requested. Reply to this email directly, view it on GitHub <[#118780 (comment)](https://github.com/NixOS/nixpkgs/pull/118780#issuecomment-815507683)>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/ABV7PJ2BFIYXBBXMTLBXJITTHVITZANCNFSM42SGJZ7Q> .

Indeed! Thank you for letting me know.
