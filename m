From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Wed, 04 Jan 2023 22:28:37 +0000
Message-ID: <201859.c1371502663@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1371502663
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got `pypy27` to build with `pythonInterpreters.pypy27_prebuilt` (and `pypy3*` to build with `pypy27`): https://github.com/NixOS/nixpkgs/pull/209100

The only issue is that `pypy27_prebuilt` is only available in `x86_64-linux` right now, however arguably it is better to have one working platform than no platforms. Also, in the future if there is interest, someone could add the `pypy27_prebuilt` for the remaining supported platforms of `pypy` and we should get it available in all platforms again.
