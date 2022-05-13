From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: Pin 4.0.3 for Darwin
Date: Fri, 13 May 2022 08:50:02 +0000
Message-ID: <172676.c1125809102@nixpkgs.nixlore.dev>
In-Reply-To: <172676@nixpkgs.nixlore.dev>
References: <172676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172676#issuecomment-1125809102
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry but I'm a very, very strong no on this.
> 
> It only affects `x86_64-darwin` not `aarch66-darwin` which make this more complicated and `qemu` is now "partially" fixed in `4.1` which means the wrapper would need to be split between the darwin platforms if we want to add `qemu` to the wrapper.
> 
> We have not idea how long it will take to update the SDK, I don't think doing this is a good idea for long term maintainability.

Fair enough.
