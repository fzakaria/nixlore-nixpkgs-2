From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped times out on Hydra for aarch64-linux
Date: Sat, 11 Sep 2021 16:42:33 +0000
Message-ID: <129115.c917436303@nixpkgs.nixlore.dev>
In-Reply-To: <129115@nixpkgs.nixlore.dev>
References: <129115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129115#issuecomment-917436303
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this is still an issue, `firefox-unwrapped` has been timing out for the last few weeks on aarch64. See https://hydra.nixos.org/build/152568605.

It seems #129273 failed to backport properly to 21.05.
