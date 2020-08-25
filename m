From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix download URL
Date: Tue, 25 Aug 2020 06:26:55 +0000
Message-ID: <96221.c679828545@nixpkgs.nixlore.dev>
In-Reply-To: <96221@nixpkgs.nixlore.dev>
References: <96221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96221#issuecomment-679828545
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have nothing against changing the URL, but the old one seems to work again?

Gah, you're right - I think I was actually seeing the failure fixed by #95889, due to an older nixpkgs ref, and wrongly jumped to the conclusion that things had changed since that PR. I think we can just delete this then. Sorry for the noise.
