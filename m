From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixopsUnstable` does not build on `x86_64-darwin` because of `zfs-user-2.1.5`
Date: Wed, 05 Oct 2022 15:39:54 +0000
Message-ID: <194333.c1268608143@nixpkgs.nixlore.dev>
In-Reply-To: <194333@nixpkgs.nixlore.dev>
References: <194333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194333#issuecomment-1268608143
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're already aware of the problem (in https://github.com/nix-community/poetry2nix/pull/736). I don't know how far along they are. Maybe they could use some help with identifying new overrides that `nixops_unstable` happens to need for its deps.
