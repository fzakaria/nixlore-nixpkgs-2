From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.telescope-live-grep-args-nvim: init at 2022-11-07
Date: Mon, 14 Nov 2022 20:07:40 +0000
Message-ID: <201216.c1314309420@nixpkgs.nixlore.dev>
In-Reply-To: <201216@nixpkgs.nixlore.dev>
References: <201216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201216#issuecomment-1314309420
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was probably because you were on macos and the `postFetch` messed the hashes up, since I don't think `withPlugins` works on macos atm, I updated the grammars on linux and I will try to fix this issue in a new pr
