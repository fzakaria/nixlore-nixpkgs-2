From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Rework activation script restarts
Date: Sun, 26 Dec 2021 18:14:41 +0000
Message-ID: <150859.r840104346@nixpkgs.nixlore.dev>
In-Reply-To: <150859@nixpkgs.nixlore.dev>
References: <150859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150859#pullrequestreview-840104346
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The concept/idea sounds good to me (although I should note that I'm not familiar with that interface) and the diff seems to be fine. I really like that this makes that interface less "dangerous" and transfers the decision logic back to the normal NixOS logic `handleModifiedUnit`. So +1 for this change :) (Release notes entry and tests already included <3)

That said I must admit that I find the commit message really lacking, even for our low(?) Nixpkgs standards (normally that'd be a hard NAK for me). Would you mind explaining the reasoning in a few sentences? It doesn't have to be perfect but otherwise someone looking at the Git history in the future will have no idea why this change was made (or what it even does - without looking at the diff), etc. See also https://cbea.ms/git-commit/#seven-rules.
