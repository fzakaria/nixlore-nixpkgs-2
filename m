From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/manual: optionally render configuration.nix.5 directly from MD
Date: Tue, 07 Feb 2023 07:33:48 +0000
Message-ID: <214292.c1420316551@nixpkgs.nixlore.dev>
In-Reply-To: <214292@nixpkgs.nixlore.dev>
References: <214292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292#issuecomment-1420316551
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should be just about done with the refinements now. in the meantime we've also figured out how to speed up md parsing and rendering with python's multiprocessing module, so once this and the inevitable follow-up pr with multiprocessing support are merged we reasonably expect to build manpages from scratch in three seconds walltime.
