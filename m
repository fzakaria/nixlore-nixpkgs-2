From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 8 -> 11
Date: Sun, 30 Jan 2022 16:22:56 +0000
Message-ID: <157413.c1025178223@nixpkgs.nixlore.dev>
In-Reply-To: <157413@nixpkgs.nixlore.dev>
References: <157413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157413#issuecomment-1025178223
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Passthru tests aren't passing.

The error seems to be `stress-ng: error: [5] no CPUs found in /sys/devices/system/cpu`

Is that failure related to this PR?
