From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: Replace VM test
Date: Tue, 23 Feb 2021 16:25:43 +0000
Message-ID: <114048.c784326437@nixpkgs.nixlore.dev>
In-Reply-To: <114048@nixpkgs.nixlore.dev>
References: <114048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114048#issuecomment-784326437
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres Oh no. The upstream tests are part of the `checkPhase` already. `installCheckPhase` is for checks after the derivation has been built. You can ensure the binary is wrapped correctly, calls from `/bin/bash` are replaced etc. Although I would generally only relevant commands.
Personally, I run one or two commands just to prove the binary works. And then maybe add edge cases later on as I run into issues.
