From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest-testmon: 1.0.2 -> 1.0.3"
Date: Sun, 22 Nov 2020 15:20:49 +0000
Message-ID: <103958.c731763845@nixpkgs.nixlore.dev>
In-Reply-To: <103958@nixpkgs.nixlore.dev>
References: <103958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103958#issuecomment-731763845
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing on `master` and is causing `mnemosyne` to fail as consequence. Reported as a dependency failure in #104441
Can we get this merged to master as well?

~~Also, is the title of this issue incorrect? The code change reads as a downgrade but the title reads an upgrade.~~ please ignore, missed the "revert"
