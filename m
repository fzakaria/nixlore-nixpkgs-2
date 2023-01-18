From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Wed, 18 Jan 2023 15:11:06 +0000
Message-ID: <211117.c1387229240@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1387229240
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jys1670 I see the missing `libnvrtc.so` error, which I'll fix in another PR, thanks. Also, do you mind if I adopt your FHS approach later?

Anyway, you running into the same problem here sounds like the problem is introduced by the new version instead of the installation script, which needs more investigation.
