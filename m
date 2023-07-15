From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwru: init at 1.0.0
Date: Sat, 15 Jul 2023 12:14:14 +0000
Message-ID: <243638.c1636750068@nixpkgs.nixlore.dev>
In-Reply-To: <243638@nixpkgs.nixlore.dev>
References: <243638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243638#issuecomment-1636750068
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops It is some kind of a duplicate of @SuperSandro2000's PR https://github.com/NixOS/nixpkgs/pull/224886/ but with the latest version.
This derivation handles the `pcap-filter` feature but it seems I've missed a few things with `system-cpu-possible` and `hardeningDisable`.

Is it ok if I backport your changes @SuperSandro2000?
