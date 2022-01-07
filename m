From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 16:08:14 +0000
Message-ID: <153825.r846755632@nixpkgs.nixlore.dev>
In-Reply-To: <153825@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#pullrequestreview-846755632
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test should be listed in `nixos/tests/all-tests.nix` and maybe added to the teleport package as a passthru (see eg dhcpcd for inspiration on how that works), otherwise LGTM
