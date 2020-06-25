From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Thu, 25 Jun 2020 08:11:21 +0000
Message-ID: <91353.c649350173@nixpkgs.nixlore.dev>
In-Reply-To: <91353@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#issuecomment-649350173
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Alternatives to Perl might be other languages i.e. Python/Bash has been considered but rules out
> 
> I don't think anyone ever mentioned Nim before. To me Nim seems a good alternative to Rust and NimScript (an interpretable subset of Nim) for other scripts. NimScript can also, like Python, be used on e.g. Windows, so it could be very interesting as a stdenv language.
> 
> Anyway, I'm not saying we should change. I think this here is fine.

Cannot say much about the language - I assume the binaries will be a bit larger due larger runtime support. However portability is not really a concern since `nixos-generate-config` will depend on Linux APIs quite heavily to detect hardware. For further language discussions please use the RFC instead.
