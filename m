From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Even more minimal JRE
Date: Sat, 30 Apr 2022 10:31:58 +0000
Message-ID: <169775.c1113964964@nixpkgs.nixlore.dev>
In-Reply-To: <169775@nixpkgs.nixlore.dev>
References: <169775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169775#issuecomment-1113964964
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sgtm. For repro,  you can use `nix-store -r --check` to rebuild on the same machine even. (Although that doesn't check instruction set impurities, fwiw. This stuff is best-effort anyway.) See  https://wiki.debian.org/ReproducibleBuilds/Howto for binary reproducibility hints.
