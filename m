From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Fri, 25 Mar 2022 19:16:19 +0000
Message-ID: <155517.c1079358037@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1079358037
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No there's nothing special about `knownHosts`. I think all values of the module system should be overridable. If we could go back I'd probably make all of those attribute sets instead.

I have planned for a while to make an RFC to deprecate lists from the module system completely, replacing it with better alternatives. E.g. a type where you can still provide a list as a value, but it converts it to an attribute set underneath.
