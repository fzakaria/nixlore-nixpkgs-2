From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Thu, 23 Nov 2023 07:31:21 +0000
Message-ID: <251706.c1823918009@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-1823918009
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, so that other libraries can sync with this derivation's version right? But it looks like that you can already obtain both src{s} and version by simply accessing the derivation attributes. Is there anything that passthru would add here?

src/version can be fetched from the derivation, but not cargoLock, which is the only thing I added to passthru in #261166 (just poped in as I noticed this linked to that PR; not actually following)
