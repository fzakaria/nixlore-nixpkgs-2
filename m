From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: cleanup
Date: Sat, 06 Mar 2021 03:22:59 +0000
Message-ID: <115158.c791852400@nixpkgs.nixlore.dev>
In-Reply-To: <115158@nixpkgs.nixlore.dev>
References: <115158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115158#issuecomment-791852400
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how much we gain from building those libraries separately in all fairness. They might be pretty quick, in which case this is perfectly fine.

I just built 2 out of the 3 libraries and it was a ~5 seconds for each. If the reason was speed I think we're fine to simplify things and have the `kodi` build system take care of it for us :+1:
