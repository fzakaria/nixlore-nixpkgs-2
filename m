From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyyaml: init at 5.4.1.1
Date: Sat, 15 Jan 2022 19:27:43 +0000
Message-ID: <154755.c1013740766@nixpkgs.nixlore.dev>
In-Reply-To: <154755@nixpkgs.nixlore.dev>
References: <154755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154755#issuecomment-1013740766
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I really want to get rid of python2 and its packages as well, this is a trivial package to add.
https://github.com/NixOS/nixpkgs/pull/155145

---

To elaborate. It is a pain for the Python 3 maintainers to keep putting effort in Python 2 packages. They don't have to bother, but it needs people that want to maintain Python 2 packages to step up. For the Python 3 maintainers I'd say, just don't bother with PR's targetting Python 2. And for whoever wants to get Python 2 packages in, don't touch `python-packages.nix`.
