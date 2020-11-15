From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.5.0 -> 0.6.0-rc1
Date: Sun, 15 Nov 2020 11:32:37 +0000
Message-ID: <103817.c727555350@nixpkgs.nixlore.dev>
In-Reply-To: <103817@nixpkgs.nixlore.dev>
References: <103817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103817#issuecomment-727555350
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (It failed on Windows)

Yes, it seems only the Windows packaging step is broken in the CI (the installer does not like the `-rc2` in the version, so I assume this was broken also for `-rc1`).

OTOH maybe 0.6.0 will be released soon if time between rc1 and rc2 was only one day.
