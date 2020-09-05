From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 07:19:07 +0000
Message-ID: <97051.c687565065@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687565065
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But `libudev` attribute is there already (in aliases) and udev itself isn't included in (the current) libudev, so I assumed it would be confusing.

The only failure I knew about is fixed now :tada:  Any ideas on what else to test in particular?  (Then we can do polishing like the attribute names and reducing build-time deps.)
