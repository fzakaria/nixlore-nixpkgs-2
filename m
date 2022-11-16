From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: 0.34.1 -> 0.35.0
Date: Wed, 16 Nov 2022 14:54:23 +0000
Message-ID: <201367.c1317148968@nixpkgs.nixlore.dev>
In-Reply-To: <201367@nixpkgs.nixlore.dev>
References: <201367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201367#issuecomment-1317148968
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why should this be backported?

Because many people use it.

Indeed you yourself suggested that Meson support should be postponed, because the breakage on Darwin was unnacceptable.

> That shouldn't go to stable, especially not this late in the support cycle.

The legacy(?) waf was building it OK. It looks like a good enough reason to a backport, given that it doesn't introduce breaking changes.

Nonetheless the backport bot failed. I will not pursue it further.
