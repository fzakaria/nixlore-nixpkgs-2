From: "d4hines" <d4hines@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs run from nix develop cannot launch terminal or extensions with binaries
Date: Mon, 25 Apr 2022 11:52:23 +0000
Message-ID: <169464.c1108472901@nixpkgs.nixlore.dev>
In-Reply-To: <169464@nixpkgs.nixlore.dev>
References: <169464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169464#issuecomment-1108472901
X-GitHub-Login: d4hines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this issue upgrading nixpkgs from rev `1d08ea2bd83abef174fb43cbfb8a856b8ef2ce26` to rev `30d3d79b7d3607d56546dd2a6b49e156ba0ec634`

I was getting a libc error `undefined symbol: __nptl_change_stack_perm`.
