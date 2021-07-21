From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer fails to build in nixos-unstable
Date: Wed, 21 Jul 2021 20:52:14 +0000
Message-ID: <130969.c884491423@nixpkgs.nixlore.dev>
In-Reply-To: <130969@nixpkgs.nixlore.dev>
References: <130969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130969#issuecomment-884491423
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a side effect of switching to Python 3.9 as default. Upstream has resolved this issue in v1.5.13 and newer.
