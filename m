From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud: init at 3.5.0
Date: Fri, 14 Jan 2022 23:59:16 +0000
Message-ID: <154058.c1013550130@nixpkgs.nixlore.dev>
In-Reply-To: <154058@nixpkgs.nixlore.dev>
References: <154058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154058#issuecomment-1013550130
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you also remove the trailing period from the commit and pr title please

@06kellyjac Done!

> The tts versions fails to build for me
> This is happening on a normal x86_64-linux computer

So far I haven't been able to reproduce. It builds on my x86_64 NixOS machine and I was also able to build successfully on a brand new x86_64 droplet on Digital Ocean running Ubuntu 21.04. I installed Nix 2.5.1 with the standard multi-user installation instructions, cloned Nixpkgs at this branch, and ran `nix-build -A blightmud-tts` without any error.

@legendofmiracles If you have any thoughts on what might be different with your system vs my test Droplet I'd be willing to try more to reproduce the errors you observe but since myself and @jmc-figueira reported success building both packages I'm not sure what to try next without more information.
