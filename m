From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Mon, 19 Apr 2021 13:01:50 +0000
Message-ID: <105002.c822448545@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-822448545
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is simply not something we ill accept to fix in nixpkgs beam subsystem anytime soon. The mix lockfile is not stable and we do not have a nice interface to it, so any mix2nix will be unstable and not properly reproducible. So we rely on FOD for the time being here. If you want to deal with the breakage when it happens in your own project, no problem ofc :smile:
