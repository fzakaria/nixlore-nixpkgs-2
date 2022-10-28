From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Fri, 28 Oct 2022 17:12:08 +0000
Message-ID: <197254.c1295248802@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1295248802
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good idea, yeah. Is there a stage-1 or initrd test I could extend where checking this sort of thing makes sense? I've found a btrfs test that could use a mount-point with space in it but it doesn't test initrd.

Since that'd be my first NixOS test, I'd rather do that in a separate PR and get this one in before branch-off. Perhaps I'd also wait for the new test infra that will come after 22.11 in the soonest.
