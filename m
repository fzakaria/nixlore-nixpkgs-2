From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-specific/linux: replace name with pname&version
Date: Fri, 27 Aug 2021 19:36:05 +0000
Message-ID: <135921.r740837722@nixpkgs.nixlore.dev>
In-Reply-To: <135921@nixpkgs.nixlore.dev>
References: <135921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135921#pullrequestreview-740837722
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah I think the check error message is misleading. `cachix: CppStdException "Exception: path '/nix/store/rl1bm7f6z36yvjrmwny1wz4lrnq1nm9i-python3.9-watchdog-2.1.4' is not valid; type: nix::InvalidPath"` happened because python3.pkgs.watchdog failed to build as a dependency of the manual. (Might have run out of resources or timed out)

However python3.pkgs.watchdog builds locally for me, so LGTM.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
