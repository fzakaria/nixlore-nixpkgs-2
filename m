From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Sat, 18 Jul 2020 14:18:27 +0000
Message-ID: <93401.c660489704@nixpkgs.nixlore.dev>
In-Reply-To: <93401@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#issuecomment-660489704
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works now!

Here is a demonstration of the german voices. (it's still very bad)

https://peertube.social/videos/watch/285ff782-3b68-45b4-92e6-e2c17cb642e8

I'm not sure if it's OK to enable mbrola by default in espeak-ng, since it adds 648 MB to the closure. But without it it is not really usable. @aske any opinion?

I don't see a way to package the voices separately, since the path is hardcoded in the patch.
