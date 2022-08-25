From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG regression with YubiKey
Date: Thu, 25 Aug 2022 01:20:58 +0000
Message-ID: <188228.c1226663061@nixpkgs.nixlore.dev>
In-Reply-To: <188228@nixpkgs.nixlore.dev>
References: <188228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188228#issuecomment-1226663061
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This regression has definitely come from PR #183753, because if I have my user profile updated to the latest commit of `nixpkgs-unstable`, but set `programs.gpg.package` (in the home-manager module) to use the `gnupg` package from a separate flake input that is pinned to commit 22e81f39ace64964bae3b6c89662d1221a11324c (the last commit to `nixpkgs/pkgs/tools/security/gnupg`/ before this PR was merged), then I get the correct behaviour.~
