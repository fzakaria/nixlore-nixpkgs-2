From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Fri, 07 Jan 2022 01:02:06 +0000
Message-ID: <153211.rc779963995@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc778395907@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc778395907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r779963995
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config-minimal.nix b/nixos/lib/eval-config-minimal.nix
> @@ -0,0 +1,47 @@
> +let
> +  # The warning is in a top-level let binding so it is only printed once.
> +  experimentalWarning = warn "lib.nixos.evalModules is experimental and subject to change. See nixos/lib/default.nix" null;

> for relaxation

I realize that this may come across wrong, as if I don't value the reviewers' time. I wouldn't be doing this if the result wasn't valuable, which I think the PoC has shown.

As to why relaxing: the work is uncomplicated, particularly rebasing the commits from the PoC and refactoring (particularly in the almost-mathematical sense) is enjoyable to me.

Anyway, I'll stop talking before I make things complicated :)
