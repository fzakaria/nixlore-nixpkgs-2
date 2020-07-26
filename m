From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Raspberry Pi 4B SD-Card Install Image
Date: Sun, 26 Jul 2020 16:24:39 +0000
Message-ID: <93824.c664009062@nixpkgs.nixlore.dev>
In-Reply-To: <93824@nixpkgs.nixlore.dev>
References: <93824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93824#issuecomment-664009062
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 You are right, the `root_owner` option is not good enough to do what we want. What does confuse me is how the store paths in the image actually have my user's UID, even through they are built by a nixbld user.
