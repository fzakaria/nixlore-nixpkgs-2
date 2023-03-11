From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 2.0.2 -> 2.1, mark as broken
Date: Sat, 11 Mar 2023 07:01:34 +0000
Message-ID: <218310.c1464846409@nixpkgs.nixlore.dev>
In-Reply-To: <218310@nixpkgs.nixlore.dev>
References: <218310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218310#issuecomment-1464846409
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is caused by gtk-rs/gtk4-rs#1201, similar issues in Nixpkgs: #216760 #216770 #219216 #220611. Upgrading gtk4-rs to 0.4.9 should fix this.
