From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Sat, 23 Oct 2021 21:51:30 +0000
Message-ID: <141959.c950222610@nixpkgs.nixlore.dev>
In-Reply-To: <141959@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#issuecomment-950222610
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setting the SHELL_PATH is a variable that has been there since at least 2007 and is not needed anymore.

[`80e42ed` (#142602)](https://github.com/NixOS/nixpkgs/pull/142602/commits/80e42edb24b165007e07726a450adccda38206fe) fixes the build shell reference by adding bash to buildInputs
