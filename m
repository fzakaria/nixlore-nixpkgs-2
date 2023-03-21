From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cimg,gmic,gmic-qt: 3.2.1 -> 3.2.2
Date: Tue, 21 Mar 2023 17:34:27 +0000
Message-ID: <221713.c1478319729@nixpkgs.nixlore.dev>
In-Reply-To: <221713@nixpkgs.nixlore.dev>
References: <221713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221713#issuecomment-1478319729
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we backport this to 22.11 since the update includes a critical bug fix?

Actually I just noticed 22.11 is still on G'MIC 3.1 (and so 3.1 -> 3.2 would be a bigger upgrade than 3.2.1 -> 3.2.2). I don't see any specific mentions of breaking or incompatible changes at <https://discuss.pixls.us/t/release-of-gmic-3-2/30567>, though, so I think it can still be a candidate for backporting

I'll make a manual backport shortly
