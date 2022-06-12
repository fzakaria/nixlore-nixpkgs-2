From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_upower:_0.99.17_=E2=86=92_0.99.19?=
Date: Sun, 12 Jun 2022 10:15:46 +0000
Message-ID: <177033.c1153121600@nixpkgs.nixlore.dev>
In-Reply-To: <177033@nixpkgs.nixlore.dev>
References: <177033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177033#issuecomment-1153121600
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I'm speaking from a lack of familiarity with upower outside of using it, but - I guess it should be ok? If the expectation is that the tests can only run from tmpfs (or reasonably fast and idle disks, I haven't actually managed to get it to fail consistently when throwing it at my build machines), in theory I don't see using eatmydata to be as much of a departure from intention.

Would be nicer if the tests didn't rely on any of this, but I'm not eager to dive into trying to fix them 😅
