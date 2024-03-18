From: "kbingham" <kbingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: does not build reproducibly
Date: Mon, 18 Mar 2024 17:48:03 +0000
Message-ID: <230289.c2004565590@nixpkgs.nixlore.dev>
In-Reply-To: <230289@nixpkgs.nixlore.dev>
References: <230289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230289#issuecomment-2004565590
X-GitHub-Login: kbingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, indeed - so that's correct - but in /every/ case (not just nix) it is not possible to have additional signed modules beyond those signed by (the distribution).

It's our expectation that the distribution is in control of the signing. Either the default, as here by discarding the keys, or by ensuring that any trusted IPAs are signed accordingly.

In regards to your proposal on the libcamera-devel mailing list - I'll add that to our next libcamera call tomorrow to bring it up and get feedback.
