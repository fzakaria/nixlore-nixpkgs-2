From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 13 Mar 2021 15:14:25 +0000
Message-ID: <98734.c798493018@nixpkgs.nixlore.dev>
In-Reply-To: <98734@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#issuecomment-798493018
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar , hmm, I cannot reproduce, it works for me. For you it looks like `beaker` is importing `pycryptodome` but it then fails to load `pycryptodome-3.9.9/lib/python3.9/site-packages/Crypto/Util/../Hash/_MD5.cpython-38-x86_64-linux-gnu.so`.
Maybe `pycryptodome` should be added to the `propagatedBuildInputs` of `beaker`, I don't know.
I cannot reproduce even when using `python39Packages` :/
