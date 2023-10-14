From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 08:13:49 +0000
Message-ID: <260006.c1762709875@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#issuecomment-1762709875
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there an easy way to test out NixOS modules without building the entire branch? I know they don’t overlay.
> 
> please see [`master`/nixos/README.md](https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md?rgh-link-date=2023-10-13T10%3A26%3A35Z)

Hmm, "testing changes" there seems to suggest rebuilding with a local nixpkgs tree so presumably "building the entire branch", is there another way I missed?

I generally copy the service file to test in my /etc/nixos tree, update services.foo to anything else that doesn't conflict with something in nixpkgs and use that (adding the file to `imports` somewhere); but I'd also be curious to know if there's a better way of doing it; in this particular case there's a lot to rename so it wasn't exactly practical, see: https://cgit.notk.org/asmadeus/nixos-config.git/commit/?id=cff13c93469de890843b1245d3946f25c12dba19
Probably best to just use a nixpkgs fork at this point...
