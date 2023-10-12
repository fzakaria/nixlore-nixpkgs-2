From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Thu, 12 Oct 2023 13:17:32 +0000
Message-ID: <259891.c1759597641@nixpkgs.nixlore.dev>
In-Reply-To: <259891@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#issuecomment-1759597641
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nixosTests.xfce no longer evals after this PR with `error: The option `nodes.machine.services.xserver.xkb' is used but not defined.`.

https://logs.ofborg.org/?key=nixos/nixpkgs.259891&attempt_id=905a58a7-d11b-44cb-ab93-4aa493791fc1
