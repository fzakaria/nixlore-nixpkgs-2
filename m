From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Thu, 15 Jun 2023 02:52:40 +0000
Message-ID: <222981.r1480517325@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#pullrequestreview-1480517325
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The mechanics of this are really sound. Great work. Implementation guts may need a bit more clarity, especially because that's where all the magic is done it shouldn't be magical.

Most of the examples in the prose section can go to the respective functions' documentation. The derivation-related stuff absolutely needs to be documented in `mkDerivation`, otherwise it will be very hard to discover. And instead of showing how to play around with the library, the prose should briefly provide some rationale and guidance.

We could pair on the remaining text when the examples are out of the way.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>
