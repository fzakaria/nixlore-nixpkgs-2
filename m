From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 10 Jan 2024 22:15:19 +0000
Message-ID: <248547.c1885827890@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1885827890
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh forgot to follow-up: this builds up to `cudaPackages.saxpy` just fine on x86_64-linux, but building for aarch64-linux (in qemu) fails early on with https://gist.github.com/SomeoneSerge/dbe6a289cb1d1ebf3c5db31f0d3a4be3


EDIT: I should rebase first probably
