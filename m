From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.numba: added optional CUDA support
Date: Mon, 04 Apr 2022 17:01:53 +0000
Message-ID: <167194.c1087796880@nixpkgs.nixlore.dev>
In-Reply-To: <167194@nixpkgs.nixlore.dev>
References: <167194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167194#issuecomment-1087796880
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did work with `cudatoolkit_11` (which is 11.6). I just thought considering that many data science people might use both together and `jaxlib` already also uses tensorflow_compat, I go the same way to avoid creating two derivations in the common cases.
