From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Fri, 03 Dec 2021 06:05:26 +0000
Message-ID: <147658.c985241990@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658#issuecomment-985241990
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> another option would be to use `NIX_LDFLAGS = [ "-lstdc++" ];`. But this should probably fixed upstream if that's the case

this actually works. on systems other than nixos its not a problem so adding it upstream is a bit overkill
