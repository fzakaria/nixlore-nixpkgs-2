From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi: youtube plugin is failing
Date: Mon, 17 Apr 2023 21:35:10 +0000
Message-ID: <226613.c1512114700@nixpkgs.nixlore.dev>
In-Reply-To: <226613@nixpkgs.nixlore.dev>
References: <226613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226613#issuecomment-1512114700
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can, if I find the time! One thing I do not understand is that the `infotagger` dependency is an old one. I could see that the YouTube plugin is failing because the new dependency `inputstream.adaptive` is missing, but it seems to fail because of `infotagger` (which is also not provided by Nixpkgs, but why didn't it fail before?).
