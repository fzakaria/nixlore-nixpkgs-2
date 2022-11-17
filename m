From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: Add rubberband support
Date: Thu, 17 Nov 2022 17:59:52 +0000
Message-ID: <201659.c1319005990@nixpkgs.nixlore.dev>
In-Reply-To: <201659@nixpkgs.nixlore.dev>
References: <201659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201659#issuecomment-1319005990
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested locally by going through the reproduction steps of #201654, but now they continue differently:

4. see that Pitch Compensation is **en**abled
6. apply pitch compensation
7. preview ("prehear") the project, indeed the speed is lower now with the same pitch
8. render the project, same result
