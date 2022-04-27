From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: 1.21.1 -> 1.22.0
Date: Wed, 27 Apr 2022 20:25:36 +0000
Message-ID: <170535.c1111447675@nixpkgs.nixlore.dev>
In-Reply-To: <170535@nixpkgs.nixlore.dev>
References: <170535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170535#issuecomment-1111447675
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See the [original commit](https://github.com/NixOS/nixpkgs/commit/31cf1ff4ee6d7181a679f1d5bcd7a5d82e6f7c5e) for how to test it.

:thinking: I wonder how it was working all the time given that hrtf files are in openal/hrtf and the patch doesn't add the subdir argument to the path. Also, I wonder how the NIX_LDFLAGS workaround works given that it will load the symbols from dlopen unless you specify `-DALSOFT_DLOPEN=OFF` (and then you shouldn't need the workaround at all). And, finally, this PR doesn't add pipewire to the buildInputs :P
