From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piglit: init at unstable-2020-10-28
Date: Mon, 02 Nov 2020 17:57:58 +0000
Message-ID: <101941.r521863700@nixpkgs.nixlore.dev>
In-Reply-To: <101941@nixpkgs.nixlore.dev>
References: <101941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101941#pullrequestreview-521863700
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! A first stab at a review (I have to look at the package in a bit more detail).

I also noticed while compiling that CMake complains about libffi and pthread-stubs missing. Are these necessary?
