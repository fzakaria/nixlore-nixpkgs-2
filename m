From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.notify-py: 0.3.3 -> 0.3.38
Date: Sat, 10 Dec 2022 22:48:59 +0000
Message-ID: <205413.r1212624402@nixpkgs.nixlore.dev>
In-Reply-To: <205413@nixpkgs.nixlore.dev>
References: <205413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205413#pullrequestreview-1212624402
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Breaks `toggl-cli`, which builds on master.

May just need to relax the requirements:
```
ERROR: Could not find a version that satisfies the requirement notify-py==0.3.3 (from togglcli)
ERROR: No matching distribution found for notify-py==0.3.3
```
