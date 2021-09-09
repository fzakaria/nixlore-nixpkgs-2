From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: 0.32.3 -> 0.33
Date: Thu, 09 Sep 2021 07:23:22 +0000
Message-ID: <136917.c915832008@nixpkgs.nixlore.dev>
In-Reply-To: <136917@nixpkgs.nixlore.dev>
References: <136917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136917#issuecomment-915832008
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested these changes and can confirm they work with the latest emacs notmuch packages.

FWIW, when overriding `gnupg = gnupg23;` from #121083 building notmuch in version 0.33 still fails, but I suspect that's an upstream bug.
