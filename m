From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.15 -> 2.0.17
Date: Sun, 27 Aug 2023 09:39:56 +0000
Message-ID: <250950.r1597105975@nixpkgs.nixlore.dev>
In-Reply-To: <250950@nixpkgs.nixlore.dev>
References: <250950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250950#pullrequestreview-1597105975
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes looks good, tests are passing.

https://github.com/eclipse/mosquitto/blob/v2.0.17/ChangeLog.txt

Fixes CVE-2023-28366, CVE-2023-0809 and CVE-2023-3592.

Result of `nixpkgs-review pr 250950` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- collectd
- domoticz
- ebusd
- mosquitto
- owntracks-recorder

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
