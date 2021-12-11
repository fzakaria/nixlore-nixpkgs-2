From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ipfs:_0.10.0_=E2=86=92_0.11.0?=
Date: Sat, 11 Dec 2021 18:30:58 +0000
Message-ID: <150072.c991740639@nixpkgs.nixlore.dev>
In-Reply-To: <150072@nixpkgs.nixlore.dev>
References: <150072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150072#issuecomment-991740639
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ipfshttpclient` breaks frequently when updating IPFS but is unfortunately not that well maintained. PubSub is an experimental feature in IPFS. Until a proper fix exists in `ipfshttpclient` I think the best thing to do is to just disable that test.
