From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase no longer builds on x86_64-darwin with zlib 1.2.12
Date: Thu, 07 Apr 2022 22:41:24 +0000
Message-ID: <167708.c1092275350@nixpkgs.nixlore.dev>
In-Reply-To: <167708@nixpkgs.nixlore.dev>
References: <167708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167708#issuecomment-1092275350
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to use nixos-unstable with home-manager in a non nixOS distro? If it is, I had no idea.

I use `nixos-unstable` (along with `nixos-21.11`) on macOS, so presumably yes. The branch isn’t NixOS-specific. It’s just what criteria are used to advance the branch (so sometimes things are broken on Darwin IME).
