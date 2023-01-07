From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.gsasl: fix build
Date: Sat, 07 Jan 2023 15:56:08 +0000
Message-ID: <209256.c1374524046@nixpkgs.nixlore.dev>
In-Reply-To: <209256@nixpkgs.nixlore.dev>
References: <209256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209256#issuecomment-1374524046
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as niche interactions, it is complicated. I don't have use for `pkgsStatic.gsasl` by itself, but it is build dependency of something else, that I do care about and also needs fix. So I have to merge fixes for a lot of stuff I don't personally use, since I will have hard time to merge fixes with description like "It fixes foo in configure '+bar -baz -bzr', but I am too lazy to fix '+bar +baz +bzr'" configuration.
