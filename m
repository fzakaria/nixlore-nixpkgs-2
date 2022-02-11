From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.64.0 -> 1.64.2
Date: Fri, 11 Feb 2022 13:48:32 +0000
Message-ID: <159220.c1036231572@nixpkgs.nixlore.dev>
In-Reply-To: <159220@nixpkgs.nixlore.dev>
References: <159220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159220#issuecomment-1036231572
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is broken (at least timeout) on aarch64 since the wayland test is initially added in #123680 **or** vscodium is updated to 1.63.0 in #149829. And as mentioned in https://github.com/NixOS/nixpkgs/pull/150796#issuecomment-994471248 hydra.nixos.org is currently providing wrong information on both xorg and wayland test for aarch64-linux.
