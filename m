From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teensy-loader-cli: 2.1+unstable=2021-04-10 -> 2.2
Date: Wed, 09 Nov 2022 11:08:42 +0000
Message-ID: <198461.r1173830517@nixpkgs.nixlore.dev>
In-Reply-To: <198461@nixpkgs.nixlore.dev>
References: <198461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198461#pullrequestreview-1173830517
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There are other two occurrences of `pname` around the code. Change them to `finalAtts.pname`.

Even better, write `teensy-loader-cli` directly.
