From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.22.0 -> 0.23.2
Date: Tue, 25 Aug 2020 19:41:45 +0000
Message-ID: <96291.c680231612@nixpkgs.nixlore.dev>
In-Reply-To: <96291@nixpkgs.nixlore.dev>
References: <96291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96291#issuecomment-680231612
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo I did, yes. That file appears to be unchanged between the two releases. Another option going forward would be to use `buildGoModule` instead, which would enable eliminating the `deps.nix` step.
