From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbabel2: use python3
Date: Sun, 30 Jan 2022 19:41:25 +0000
Message-ID: <157367.c1025215648@nixpkgs.nixlore.dev>
In-Reply-To: <157367@nixpkgs.nixlore.dev>
References: <157367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157367#issuecomment-1025215648
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't even remember why openbabel 2 was using python 2 in the first place.

It was using `python` before https://github.com/NixOS/nixpkgs/pull/154687, but that's an alias for `python2`. So it was probably just an accident.
