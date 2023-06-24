From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: implement systemd.network-wait-online.ignore option
Date: Sat, 24 Jun 2023 09:45:52 +0000
Message-ID: <238939.r1496462781@nixpkgs.nixlore.dev>
In-Reply-To: <238939@nixpkgs.nixlore.dev>
References: <238939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238939#pullrequestreview-1496462781
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case you don't know already, `systemd.network.wait-online.anyInterface = true;` may also fix your issue.

But anyways, considering that we already expose `--any` over the module system, I'd be fine with doing the same for `--ignore`.
