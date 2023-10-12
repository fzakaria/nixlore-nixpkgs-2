From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beeper: 3.71.16 -> 3.80.17
Date: Thu, 12 Oct 2023 03:43:26 +0000
Message-ID: <259636.c1758865282@nixpkgs.nixlore.dev>
In-Reply-To: <259636@nixpkgs.nixlore.dev>
References: <259636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259636#issuecomment-1758865282
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean a maintainer? If so, I'd be happy to.

Was there a reason you used `qt5.callPackage` for Beeper? AFAICT it doesn't use QT, and even if it did, I'm not sure if the QT stuff in Nixpkgs would work correctly on an AppImage. The change I have prepared to fix the wrapper for Wayland changes it to use the basic callPackage and mkDerivation instead, but I'll have to reconsider if it was needed for something.

And one more question: do recent versions of Beeper crash often for you? I can't get it to stay open for even a minute at a time anymore, and I'm wondering if that's specific to me.
