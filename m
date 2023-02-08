From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: build ffi modules (fixes #165079)
Date: Wed, 08 Feb 2023 16:21:10 +0000
Message-ID: <189551.c1422887511@nixpkgs.nixlore.dev>
In-Reply-To: <189551@nixpkgs.nixlore.dev>
References: <189551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189551#issuecomment-1422887511
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding `pulseaudio` to `propagatedBuildInputs` does the trick. No need to build the ffi modules manually.
