From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indlib: 1.8.9 -> 1.9.0
Date: Sat, 24 Apr 2021 15:13:02 +0000
Message-ID: <120459.c826107327@nixpkgs.nixlore.dev>
In-Reply-To: <120459@nixpkgs.nixlore.dev>
References: <120459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120459#issuecomment-826107327
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an aarch64 system to test on, but I assume one of the indi-firmware drivers is platform specific. If so, it should build now, I made indi-full only wrap indi-firmware into the environment on x86_64
