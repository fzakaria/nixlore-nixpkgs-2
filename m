From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: fix bugs related to `InaccessiblePaths=`
Date: Sun, 09 Oct 2022 19:02:56 +0000
Message-ID: <195003.c1272607922@nixpkgs.nixlore.dev>
In-Reply-To: <195003@nixpkgs.nixlore.dev>
References: <195003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195003#issuecomment-1272607922
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a thought but we're getting some pretty long shell scripts in `github-runner.nix`, maybe they could be moved to external `.sh` files?

Bash scripts tend to be a mess easily. I know what you mean but I think it’s still acceptable to keep it as is.
