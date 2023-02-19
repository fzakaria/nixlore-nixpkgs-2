From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.ha-ffmpeg: 3.0.2 -> 3.1.0
Date: Sun, 19 Feb 2023 19:41:59 +0000
Message-ID: <216859.c1436074628@nixpkgs.nixlore.dev>
In-Reply-To: <216859@nixpkgs.nixlore.dev>
References: <216859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216859#issuecomment-1436074628
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "Complete reformatting" is a bit of a stretch...could the commit message be better, sure.

You also added `format = "setuptools"`, and changed `disabled` to `pythonOlder "3.7"`. All (at least the first?) which should have been done in the bump, if I'm understanding correctly.
