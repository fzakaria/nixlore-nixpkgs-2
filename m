From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_17 cannot build with -race
Date: Sun, 26 Sep 2021 06:06:44 +0000
Message-ID: <139496.c927240525@nixpkgs.nixlore.dev>
In-Reply-To: <139496@nixpkgs.nixlore.dev>
References: <139496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139496#issuecomment-927240525
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, deleted `~/.cache/go-build`, and now everything's fine. So, this sounds like some kind of upstream Go issue, nothing to do with Nix. Sorry for the noise.
