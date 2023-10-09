From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: use default features
Date: Mon, 09 Oct 2023 23:46:22 +0000
Message-ID: <260088.c1754067523@nixpkgs.nixlore.dev>
In-Reply-To: <260088@nixpkgs.nixlore.dev>
References: <260088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260088#issuecomment-1754067523
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this upstream but forgot it here (I mostly just use the upstream flake); thanks!

> I'm undecided on whether to add watchman as a propagated input, so leaving this as the minimal fix for now.

It doesn't take effect unless the `core.fsmonitor` variable is set to `watchman`, so I think it's OK to leave it out.
