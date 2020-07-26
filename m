From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: fix macvlan tests
Date: Sun, 26 Jul 2020 11:12:37 +0000
Message-ID: <93893.c663974681@nixpkgs.nixlore.dev>
In-Reply-To: <93893@nixpkgs.nixlore.dev>
References: <93893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93893#issuecomment-663974681
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah well, this works as long as the dynamic address hasn't been allocated to some other machine when the static lease gets introduced. So I wouldn't recommend such an overlap in practice, but it should work here.
