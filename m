From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 24 Jan 2021 22:36:45 +0000
Message-ID: <105910.c766451815@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-766451815
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any further ideas on the `list-generation`?
- Could some information on flakes (if available) be useful? `nixos-version --revision` output? Truncated? (side note: the error message for "no hash found" is written to `stdout` and not `stderr`)
- Is the `configuration-name` of interest? Do people use it in a way that makes sense to show it?
- What about showing it in a pager? The output might be long...

I think it would be good to have a sort of stable output format for the future (or go the `git` way and have `--porcelain` versions of it?)
