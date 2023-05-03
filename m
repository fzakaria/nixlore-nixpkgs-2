From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: build with Qt6
Date: Wed, 03 May 2023 21:21:48 +0000
Message-ID: <227301.c1533767651@nixpkgs.nixlore.dev>
In-Reply-To: <227301@nixpkgs.nixlore.dev>
References: <227301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227301#issuecomment-1533767651
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the consensus seems to be that there is no real problem in moving to building with Qt6, I changed the PR to only build with Qt6.
I guess we'll see whether someone complains about this move breaking something.

On NixOS with KDE Plasma QOwnNotes built with Qt6 looks just fine. I've also successfully built it on x86_64-darwin, and the only issue I've seen, is that the title bar is not adapting to my dark system theme, but I guess that's manageable.
