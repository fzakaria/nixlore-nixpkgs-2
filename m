From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-20.03] fontforge: 20190413 -> 20200314
Date: Mon, 20 Jul 2020 13:35:51 +0000
Message-ID: <93496.c661043623@nixpkgs.nixlore.dev>
In-Reply-To: <93496@nixpkgs.nixlore.dev>
References: <93496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93496#issuecomment-661043623
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good idea, although I guess the generated fonts don't inherit the vulnerability. So it's only users of fontforge itself that are at risk, not users of the huge number of reverse dependencies of fontforge.

Could you target the `staging-20.03` branch? `fontforge` rebuilds a lot.
