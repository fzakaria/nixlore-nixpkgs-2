From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Fri, 25 Dec 2020 17:21:32 +0000
Message-ID: <101071.c751273648@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#issuecomment-751273648
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried `hydra-eval-jobs -I . nixos/release-combined.nix --option allow-import-from-derivation false --verbose` and it finished successfully after 4.5 hours.
> Building a system fails as @bqv pointed out as `apparmor-parser-3.0.0` fails to build.

@Flakebi thanks for the report, I've added a commit updating AppArmor from `3.0.0` to `3.0.1` which [should fix](https://gitlab.com/apparmor/apparmor/-/wikis/Release_Notes_3.0.1#highlighted-fixes-or-improvements) the build on Linux `>= 5.9`.
