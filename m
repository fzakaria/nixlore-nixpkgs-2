From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix -qt build
Date: Thu, 12 May 2022 05:07:31 +0000
Message-ID: <172451.c1124534392@nixpkgs.nixlore.dev>
In-Reply-To: <172451@nixpkgs.nixlore.dev>
References: <172451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172451#issuecomment-1124534392
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built locally including libreoffice-still and libreoffice-fresh?

I agree that this reduces the amount of Qt hacks (manually editing includes is not clean either), so if it doesn't break what works, I am fine with it. (Feel free to self-merge)

I am not exactly happy with the fact that nixpkgs-fmt makes the argument list a few screens long, but apparently someone tries to run nixpkgs-fmt from time to time anyway, so eventually this ladder will sneak in, and it can as well be now.
