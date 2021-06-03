From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Thu, 03 Jun 2021 09:06:27 +0000
Message-ID: <125372.c853713910@nixpkgs.nixlore.dev>
In-Reply-To: <125372@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#issuecomment-853713910
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd still like to merge this as tmux is not exactly beginner-friendly (not everyone knows how to use tmux).
> 
> @Synthetica9 do you plan to implement the prompt or do we merge it as-is?

I think a merge as-is is fine, if we want proper shell support we should probably do it on a different backend (maybe we can plug into the tmux backend even if not using tmux?)
