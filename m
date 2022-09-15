From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules/pyahocorasick: allow support for byte strings
Date: Thu, 15 Sep 2022 11:01:02 +0000
Message-ID: <191154.c1247941494@nixpkgs.nixlore.dev>
In-Reply-To: <191154@nixpkgs.nixlore.dev>
References: <191154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191154#issuecomment-1247941494
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is mostly forbidden in pythonPackages due to pip not handling multiple variants of the same package.

@SuperSandro2000 I wasn't aware that pip wouldn't handle this. Would [this](https://github.com/armijnhemel/binaryanalysis-ng/pull/330/files) be a better way of doing it (having the end user manually set `preBuild` as opposed to defining an option in nixpkgs)?

If so, since the input flag I proposed, when `true`, actually disables my proposed `preBuild` text (as opposed to enabling it, as your recommended fix seems to suggest), I suppose the best thing to do is to set the flag downstream and close this PR.
