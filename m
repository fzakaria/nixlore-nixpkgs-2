From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: apply CVE patches
Date: Tue, 14 Dec 2021 23:18:21 +0000
Message-ID: <150742.c994130246@nixpkgs.nixlore.dev>
In-Reply-To: <150742@nixpkgs.nixlore.dev>
References: <150742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150742#issuecomment-994130246
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the version darwin uses is the same one linux will use if `abiCompat` is set to `1.18`, we might want to deprecate / remove that configuration option if we're not backporting security patches to it and it shouldn't be used.
