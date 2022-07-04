From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit ignore deepClone and does a shallow clone anyway
Date: Mon, 04 Jul 2022 07:59:50 +0000
Message-ID: <179788.c1173482949@nixpkgs.nixlore.dev>
In-Reply-To: <179788@nixpkgs.nixlore.dev>
References: <179788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179788#issuecomment-1173482949
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I need is a concrete Nix example snippet that makes use of a property of deepClone and doesn't work without because I don't know what deepClone is useful for.  
I need to be able to understand what the script did before my patch, why it's different now and how that affects real-world deepClone usage.

Relying on a stable version is not a good idea as that will be deprecated in half a year or so and will likely break in the future. My change should also not have caused any regressions in the real world.

Given that it's taken this long for someone to find out though, I also question why we even need deepClone. I also don't really understand why you'd need it in the first place. It'd be great if you, as a real-world consumer of that feature, could enlighten me of that
