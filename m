From: "leifwalsh" <leifwalsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner impure environment
Date: Mon, 06 Feb 2023 02:07:41 +0000
Message-ID: <169812.c1418390440@nixpkgs.nixlore.dev>
In-Reply-To: <169812@nixpkgs.nixlore.dev>
References: <169812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169812#issuecomment-1418390440
X-GitHub-Login: leifwalsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also seen this problem: in my case the presence of libcurl on LD_LIBRARY_PATH causes a non-nix copy of git to fail.
