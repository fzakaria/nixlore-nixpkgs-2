From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] pipewire: 0.3.40 -> 0.3.42
Date: Mon, 21 Feb 2022 09:08:38 +0000
Message-ID: <154032.c1046631216@nixpkgs.nixlore.dev>
In-Reply-To: <154032@nixpkgs.nixlore.dev>
References: <154032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154032#issuecomment-1046631216
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only potential blocker I'm aware of would be if `lilv` is missing from the channel, but then it should have failed the ofborg eval check. The actual pipewire upgrade is quite uninteresting as it mainly consists of bugfixes. The .41 release adds support for using AirPlay devices as sinks and LV2 plugins in filter-chain but neither of those affects existing configs. The subsequent .42 addresses some regressions that were found in .41 and nothing else.
