From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql tests fail in pkgsMusl
Date: Fri, 17 Dec 2021 01:57:26 +0000
Message-ID: <150930.c996372053@nixpkgs.nixlore.dev>
In-Reply-To: <150930@nixpkgs.nixlore.dev>
References: <150930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150930#issuecomment-996372053
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Oh, that's smart looking for alpine patches!

It looks like they have another patch file that is disabling some tests, but it doesn't appear to disable the `foreign_data` test that is failing above as far as I can tell: https://github.com/alpinelinux/aports/blob/4a58f6fd7ede68b1541d6d577ba5ea0517386e4c/main/postgresql13/disable-broken-tests.patch
