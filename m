From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "qutebrowser: 2.5.4 -> 3.0.0"
Date: Sat, 26 Aug 2023 22:45:23 +0000
Message-ID: <251660.c1694515934@nixpkgs.nixlore.dev>
In-Reply-To: <251660@nixpkgs.nixlore.dev>
References: <251660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251660#issuecomment-1694515934
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#250171 was a package update. It was done pretty much as it should have been *by one of its package maintainer*.

Though maybe a day before merging wasn't much warning, I'm also not sure it warranted such warning. I'm not the one who will judge that fact.

Nixpkgs is not a hoard of old package versions.

Upstream moved to 3.0.0, thus the maintainers updated to 3.0.0. Upstream also now *supports* Qt 6, thus we follow upstream's supported use-case.

This self-merged revert done without giving ample time for the maintainers to chime-in is not the way to go. 52 minutes is not an appropriate amount of time for this situation. This is not a highly critical package, this is not a security issue.
