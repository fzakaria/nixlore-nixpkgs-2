From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ccache:_4.7.4_=E2=86=92_4.8?=
Date: Mon, 13 Mar 2023 14:24:32 +0000
Message-ID: <220993.c1466240868@nixpkgs.nixlore.dev>
In-Reply-To: <220993@nixpkgs.nixlore.dev>
References: <220993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220993#issuecomment-1466240868
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redpanda was already failing before this update, see: https://github.com/NixOS/nixpkgs/pull/220193#issuecomment-1463515084.

I also think it'd make sense to just remove ccache as a dependency. It's only going to add overhead when building in the Nix sandbox, but I'll wait before the build is fixed to try that.
