From: "xbwwj" <xbwwj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `mkShell` should set `NIX_NO_SELF_RPATH = true;` by default
Date: Mon, 10 Feb 2025 14:56:49 +0000
Message-ID: <173025.c2648257625@nixpkgs.nixlore.dev>
In-Reply-To: <173025@nixpkgs.nixlore.dev>
References: <173025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173025#issuecomment-2648257625
X-GitHub-Login: xbwwj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a motivating case, removing rpath from `mkShell` can help solving the `ld` filename space problem in https://github.com/NixOS/nixpkgs/issues/177952 .
