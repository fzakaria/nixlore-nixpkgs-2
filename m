From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Tue, 22 Mar 2022 19:21:21 +0000
Message-ID: <155517.c1075539451@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1075539451
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's specifically how I'm using `knownHosts`: https://github.com/Infinisil/nixus/blob/60ea7eb5e18d58ac7742234855b7192112fd4049/modules/ssh.nix#L38-L42. Note how the name of the entry (`"${toHost}-${hostKeyName}"`) is just a combination of the host name and the name of a key (of which there can be many), which together isn't really a sensible host name. It's just the name of an entry for overriding purposes.
