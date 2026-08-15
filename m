From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Sat, 15 Aug 2026 23:35:57 +0000
Message-ID: <126590.c5304757301@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-5304757301
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@in-a-dil-emma Have you tried to populate the `colors` file with the corresponding breeze light or dark scheme? You can find these in their respecting directories at https://invent.kde.org/plasma/libplasma/-/tree/master/src/desktoptheme.

Unrelated to your contrast issue, but my previous message was to raise awareness of this possible fix for the slowness of KDE and it's applications, which does not fix  the long env vars discussed in the OP. Perhaps it would be better to move the conversation to https://github.com/NixOS/nixpkgs/issues/363068, and finally come up with a proper fix which works correctly for everyone.
