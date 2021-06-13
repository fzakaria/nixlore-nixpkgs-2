From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: fix Bigelow & Holmes fonts license
Date: Sun, 13 Jun 2021 16:16:11 +0000
Message-ID: <126756.c860235977@nixpkgs.nixlore.dev>
In-Reply-To: <126756@nixpkgs.nixlore.dev>
References: <126756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126756#issuecomment-860235977
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stated my position in this comment: https://github.com/NixOS/nixpkgs/issues/99014#issuecomment-827924454
We are missing the license for the font: the one you linked if that of Luxi, the successor of the Lucida family. The one that come closer is [this](https://gitlab.freedesktop.org/xorg/font/bh-75dpi/-/blob/master/COPYING), but it doesn't mention Lucide Typewriter, which could be regarded as a different font for what we know.

IMHO, it's better to just patch this package to not use this font: there are tons of modern free fonts nowadays, and It's probably not a difficult task.
