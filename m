From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: allow adding custom runner name suffix
Date: Tue, 14 Feb 2023 20:35:51 +0000
Message-ID: <210576.c1430341747@nixpkgs.nixlore.dev>
In-Reply-To: <210576@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576#issuecomment-1430341747
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kwbauson I will mention that the module authors have done an absolute lovely job of making the `github-runner`/`github-runners` module(s) very extensible. I have some machines that run `github-runner` but have special requirements which make all the `systemd` hardening a real burden - it was trivial to override the NixOS options with my customized version of the upstream module.

[Check it out](https://github.com/aanderse/nix/tree/main/nixos/modules/github-runner) and see if you think the ideas here can help you.

If you still feel like this functionality is absolutely necessary and belongs upstream I guess we can keep discussing.
