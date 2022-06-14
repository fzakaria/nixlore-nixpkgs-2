From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emscripten: 3.0.0 -> 3.1.12
Date: Tue, 14 Jun 2022 19:22:30 +0000
Message-ID: <175358.c1155624390@nixpkgs.nixlore.dev>
In-Reply-To: <175358@nixpkgs.nixlore.dev>
References: <175358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175358#issuecomment-1155624390
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's a pressing reason to get this merged, I suppose okay to break it on darwin for now (though I was finally getting the emscriptenPackages to build again on darwin as of a few weeks ago!). That said, if there's nothing pressing, it'd be great to get another week or two to work on this. I feel odd posing such an open-ended question upstream and suspect that we need to do some bisecting to figure out what broke this -- at least what point release and hopefully what commit -- but I will need probably at least another week to find the time to get into that in a little more detail.
