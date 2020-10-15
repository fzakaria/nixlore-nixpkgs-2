From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: rename nixos-rebuild to nixos-config
Date: Thu, 15 Oct 2020 17:27:15 +0000
Message-ID: <100578.c709476070@nixpkgs.nixlore.dev>
In-Reply-To: <100578@nixpkgs.nixlore.dev>
References: <100578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100578#issuecomment-709476070
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-config` is an improvement over `nixos-rebuild`, but having a single `nixos` command would be even better. 

> It's trying to reach for perfection and opens a lot of rabbit holes.

I don't think it needs to be perfect immediately. E.g. we could just start by renaming `nixos-rebuild` to `nixos` and then later merging other commands into it.

> Another argument is that it's important to keep backward-compatibility.

Well, that applies to renaming nixos-rebuild to nixos-config as well. We just need to provide a compatibility symlink for some commands. (I don't think we need compatibility for nixos-option, nixos-infect, nixos-lustrate etc. since they're probably not referenced in a lot of scripts.)
