From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add packaging README regarding release versioning
Date: Fri, 14 Apr 2023 07:22:49 +0000
Message-ID: <224483.c1508048455@nixpkgs.nixlore.dev>
In-Reply-To: <224483@nixpkgs.nixlore.dev>
References: <224483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224483#issuecomment-1508048455
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the comments earlier @RaitoBezarius.

I see prior art for these documents in package-specific directories too (i.e. [chromium](https://github.com/NixOS/nixpkgs/blob/e461b078619466c1e61223ab750065a0ea30085d/pkgs/applications/networking/browsers/chromium/README.md) and so on).

I think it makes sense to describe the intended support and upgrade path in the manual, and have a separate README with any nixos-maintainer specific stuff. I'll update it in-line with that.

> Probably in "pre-release cleanup":

Thanks! I'll add a bullet point to that that's k3s specific. It feels a little weird, but perhaps other proejcts will join in on the "trim all old releases for X" bullet point list eventually.

I'll make that PR after this PR is merged so I can be sure we're all in agreement.

> Also, probably, you should build a @NixOS/k3s or be part of the https://github.com/orgs/NixOS/teams/kubernetes team to be pinged during feature freeze.

I'm happy with either approach, though I don't have permissions to change membership afaik.
Is there good prior art here, or is it all fairly ad-hoc?
I'm happy with whichever makes the most sense, but I don't know enough to know which that is.
