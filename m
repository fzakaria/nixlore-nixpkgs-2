From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 03 Jan 2021 17:33:04 +0000
Message-ID: <92708.c753650419@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-753650419
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L-as So as to the private headers I think we can do a a bit better, though I feel bad saying so as you've jumped through so many hoops already!

Anyways, while freeimage might be abandonware, libjpeg-trubo and libtiff (despite incredible confusions with forks, dead websites, similiarly named other things, etc.!!) are still actively maintained. After some digging, the code is at:

 - https://gitlab.com/libtiff/libtiff
 - https://github.com/libjpeg-turbo/libjpeg-turbo

If you could turn the patches into PRs along with an explanation of the issue, that would be much appreciated. We can then fetch the patches from the PR in the meantime. This kicks off process of the issue being resolved one way or the other, as exposing private parts of widely used packages long term is not good.
