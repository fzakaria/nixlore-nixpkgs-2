From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnma: 1.10.4 -> 1.10.6
Date: Sat, 21 Jan 2023 08:18:03 +0000
Message-ID: <211863.c1399205721@nixpkgs.nixlore.dev>
In-Reply-To: <211863@nixpkgs.nixlore.dev>
References: <211863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211863#issuecomment-1399205721
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually [1.10.7 sounds like a development release](https://gitlab.gnome.org/GNOME/libnma/-/commit/71c6a75ffd16391969892d8eaa236bf7bcb9275a). Is it 
okay to go to 1.10.6?

This PR was supposed to be just to cost less confusion once 1.10.7 is realesed since it will be the first release containing fix that will be addressing the same issue as the patch did, and i though that creating draft ready for just sha change could help if that happens.

In PR description there is the exact commit that is addressing this issue and unluckily the 1.10.6 does not contain it yet (26 minutes late). But someone else can surely upgrade to 1.10.6 before that and it should work just fine (with the patch).
