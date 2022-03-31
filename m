From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/12]_firefox:_spring_cleaning_=F0=9F=A6=8A?=
Date: Thu, 31 Mar 2022 14:58:20 +0000
Message-ID: <165161.c1084709535@nixpkgs.nixlore.dev>
In-Reply-To: <165161@nixpkgs.nixlore.dev>
References: <165161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165161#issuecomment-1084709535
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't. This is nixpkgs-*unstable*.

If out-of-tree projects want to consume Nixpkgs unstable, that's their choice. They can pin it if they need more stability out of an otherwise *unstable* channel.

Obviously we can and should notify them if possible. @marcenuc if you (and others) are maintaining Firefox in some way, I'd recommend you to put yourself in the list of maintainers. ofBorg will automatically ping you on every PR that directly touches Firefox in some way and request a review.
