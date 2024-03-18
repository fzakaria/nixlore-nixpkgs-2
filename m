From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacker unable to unpack some in-the-wild tarballs
Date: Mon, 18 Mar 2024 23:11:12 +0000
Message-ID: <191137.c2005255224@nixpkgs.nixlore.dev>
In-Reply-To: <191137@nixpkgs.nixlore.dev>
References: <191137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191137#issuecomment-2005255224
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replicated.  this should be fixable by passing `--mode=+w` to ensure all files are marked as writable.
