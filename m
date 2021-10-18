From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Mon, 18 Oct 2021 12:34:57 +0000
Message-ID: <138741.c945719242@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#issuecomment-945719242
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As this PR is merging to the master branch, the corresponding breaking changes should appear in `nixos/doc/manual/release-notes/rl-2111.section.md` under the `## Backward Incompatibilities` part.
> 
> It seems that the release note should be short, inform the user "what to do", and provide the links to detailed documentation. You can link to the documentation of the options like
> 
> ```gfm
> [`nix.daemonCPUSchedPolicy`](options.html#opt-nix.daemonCPUSchedPolicy)
> ```

Thank you. I moved it to `rl-2111.section.md` and reduced it a bit.
