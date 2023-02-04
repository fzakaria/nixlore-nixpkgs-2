From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swww: init at 0.7.2
Date: Sat, 04 Feb 2023 17:28:53 +0000
Message-ID: <202280.c1416806870@nixpkgs.nixlore.dev>
In-Reply-To: <202280@nixpkgs.nixlore.dev>
References: <202280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202280#issuecomment-1416806870
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202280` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- swww

---

Result of `nixpkgs-review pr 202280` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- swww

https://github.com/Horus645/swww/issues/59

Looks like aarch64 may need rustc 1.67.0, which is merged (#212811) but not yet available in master.

I'd probably wait for the newer rustc and see if swww 0.7.1 is out by then.
