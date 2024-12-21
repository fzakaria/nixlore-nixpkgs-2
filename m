From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow-wifi: init at 0-unstable-2024-07-25
Date: Sat, 21 Dec 2024 21:21:29 +0000
Message-ID: <259584.c2558243819@nixpkgs.nixlore.dev>
In-Reply-To: <259584@nixpkgs.nixlore.dev>
References: <259584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259584#issuecomment-2558243819
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also did some refactoring, and moved wrapping to `postFixup`, so I could use `program_PATH` and `program_PYTHONPATH`.

And added a patch from kali repositories to fix python 312 warnings about regexp.
