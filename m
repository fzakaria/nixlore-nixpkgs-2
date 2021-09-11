From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: Fix git revisions for libdvd{css,nva,read}
Date: Sat, 11 Sep 2021 13:19:17 +0000
Message-ID: <137329.r751918442@nixpkgs.nixlore.dev>
In-Reply-To: <137329@nixpkgs.nixlore.dev>
References: <137329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137329#pullrequestreview-751918442
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@dsg22 wow good catch! I'm confused why this isn't failing, though :thinking: I guess `kodi` spits a warning out that it can't find/build `libdvdcss`, etc... and continues compiling anyways?

Thank you for fixing this!

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
