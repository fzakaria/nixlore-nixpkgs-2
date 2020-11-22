From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.9.6 -> 5.9.10
Date: Sun, 22 Nov 2020 21:26:11 +0000
Message-ID: <104373.c731849725@nixpkgs.nixlore.dev>
In-Reply-To: <104373@nixpkgs.nixlore.dev>
References: <104373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104373#issuecomment-731849725
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The laptop needs to be configured to substitute from cachix and trust your cachix key.

If it's local anyways, you're probably better of `nix-copy-closure`ing the kernel though.
