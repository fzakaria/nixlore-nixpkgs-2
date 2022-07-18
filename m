From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Mon, 18 Jul 2022 23:03:50 +0000
Message-ID: <181963.c1188416497@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1188416497
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a quick note for reviewers:

I made this derivation first for the latest unstable ble.sh not v0.3.3, and downgraded it afterwards. v0.3.3 does not require git, but I left it on purpose to make it easier to upgrade. Those who want to use the latest version can override it with ease.
