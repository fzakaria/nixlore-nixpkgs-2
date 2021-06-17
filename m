From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.13.92 -> 2.13.93
Date: Thu, 17 Jun 2021 18:39:10 +0000
Message-ID: <127212.r686679085@nixpkgs.nixlore.dev>
In-Reply-To: <127212@nixpkgs.nixlore.dev>
References: <127212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127212#pullrequestreview-686679085
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at the [source code](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/fd3eebad741c0fdfce2a7e44f9b3ac8895b70a58/src/fccfg.c#L224) the sysroot of `FcConfigGetSysRoot` is NULL when not manually set (through the setter or env var) so that should be fine.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
