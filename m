From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.timezone fails on master: static timezone can be interactively changed when it shouldn't
Date: Mon, 03 Apr 2023 17:39:33 +0000
Message-ID: <224080.c1494722937@nixpkgs.nixlore.dev>
In-Reply-To: <224080@nixpkgs.nixlore.dev>
References: <224080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224080#issuecomment-1494722937
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it'd be nice to have more context in either bug reports or the nixosTests themselves.

I had to kind of reverse engineer that the test wants for `timedatectl set-timezone Asia/Tokyo` to fail (where currently it makes the change).

So, the way I understand we want to reintroduce the patch that denies the set-timezone call in timedated, right?
