From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: dynamic user + defaults
Date: Sun, 28 May 2023 15:34:15 +0000
Message-ID: <234498.r1448297548@nixpkgs.nixlore.dev>
In-Reply-To: <234498@nixpkgs.nixlore.dev>
References: <234498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234498#pullrequestreview-1448297548
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would add `machine.succeed("ntfy user list")` here https://github.com/NixOS/nixpkgs/blob/1800764ed4b0c8cd5593281a80a1128d1cf7fa4c/nixos/tests/ntfy-sh.nix#L21
to make sure the user db is always properly created :)
