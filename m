From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.10-maxminddb-2.4.0
Date: Mon, 17 Jul 2023 21:50:24 +0000
Message-ID: <243998.c1638934672@nixpkgs.nixlore.dev>
In-Reply-To: <243998@nixpkgs.nixlore.dev>
References: <243998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243998#issuecomment-1638934672
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do. The multiprocessing tests don’t work on Darwin. I was going to open a PR after my clang 16 test flake finished building, but I’ll cherry-pick and open one now since the issue is affecting users.
