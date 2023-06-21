From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add alderlake support
Date: Wed, 21 Jun 2023 16:17:49 +0000
Message-ID: <237167.c1601143121@nixpkgs.nixlore.dev>
In-Reply-To: <237167@nixpkgs.nixlore.dev>
References: <237167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237167#issuecomment-1601143121
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Most of those machines where added without real hardware and based on the linked resources like https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html
> 
> Isn't there any structured file like a JSON that can be used to generate these options automatically?

Might better to just write cpu architectures and their supported instructions into nix, and let nix automatically decide which is inferior over another.

I am new to NixOS, and it is a good chance for me to exercise nix language and to contribute to community. I would try to do the job this weekend if nobody does it before. But I am not expert in such instructions and really does not know what the `CX16` or `FMA` things do. I would try my best to not make anything break down.
