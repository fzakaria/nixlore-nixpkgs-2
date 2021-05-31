From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.websockets: add patch for CVE-2018-1000518-redux
Date: Mon, 31 May 2021 15:38:12 +0000
Message-ID: <125098.c851565418@nixpkgs.nixlore.dev>
In-Reply-To: <125098@nixpkgs.nixlore.dev>
References: <125098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125098#issuecomment-851565418
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. I'm actually getting a failure of `test_keepalive_ping_not_acknowledged_closes_connection` for `python37Packages.websockets` on one of my machines for some reason. Edit: looks like it was just being flaky :(
