From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: patch in completion scripts references to environment utilities
Date: Thu, 04 May 2023 20:06:51 +0000
Message-ID: <224474.c1535346572@nixpkgs.nixlore.dev>
In-Reply-To: <224474@nixpkgs.nixlore.dev>
References: <224474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224474#issuecomment-1535346572
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, why do we choose to patch the git core scripts by command name instead of prefixing the `PATH`?

It would be easier and mole robust to just prefix the PATH. This would be unsuitable for the completion script, but should work alright for those git-core script.
