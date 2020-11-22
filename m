From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ccache: 3.7.12 -> 4.0
Date: Sun, 22 Nov 2020 02:37:28 +0000
Message-ID: <104425.c731676220@nixpkgs.nixlore.dev>
In-Reply-To: <104425@nixpkgs.nixlore.dev>
References: <104425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104425#issuecomment-731676220
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it looks like xcrun is just a wrapper script: https://github.com/NixOS/nixpkgs/blob/dd33b3082ebd667f39d66d72968d90fe82d17dc0/pkgs/development/tools/xcbuild/wrapper.nix#L53-L80 What if you also try adding `dwarfdump` to `checkInputs`?
