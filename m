From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Sun, 10 Sep 2023 15:28:42 +0000
Message-ID: <225912.c1712843246@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1712843246
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this works! Cf. https://gist.github.com/SomeoneSerge/4832997ab09e4e71301e5469eec3066a

I forgot to mention this earlier, but I had experienced some issues with using as a remote builder the machine with that hook set up. IIRC the [show-derivation](https://gist.github.com/SomeoneSerge/4832997ab09e4e71301e5469eec3066a#file-nix-pre-build-hook-py-L23-L30) was failing due to the `.drv` file somehow not being there on the remote node. I need to check this again, but I think this raises the question about pre-build-hook's semantics: when exactly is meant to run between the build and the eval, etc
