From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvips: fix on darwin-aarch64 by providing pkg-config
Date: Sun, 15 May 2022 13:00:35 +0000
Message-ID: <173054.c1126935774@nixpkgs.nixlore.dev>
In-Reply-To: <173054@nixpkgs.nixlore.dev>
References: <173054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173054#issuecomment-1126935774
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:shrug: clearly it doesn't work quite how we think it should, because this works with `pkg-config` added, but not without.

@ofborg build python39Packages.pyvips
