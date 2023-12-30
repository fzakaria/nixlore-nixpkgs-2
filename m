From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Check if `libpng = libpng12` overrides in all-packages.nix are still necessary
Date: Sat, 30 Dec 2023 21:26:29 +0000
Message-ID: <259879.c1872610131@nixpkgs.nixlore.dev>
In-Reply-To: <259879@nixpkgs.nixlore.dev>
References: <259879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259879#issuecomment-1872610131
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin, the unmerged PRs that are left all need move the `libpng12` dependency into the derivation, which goes against the by-name recommendation. Do you want these merged or should we close this issue?
