From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-protobuf: 1.5.1 -> 1.5.2
Date: Sun, 08 Aug 2021 04:24:57 +0000
Message-ID: <118057.c894740934@nixpkgs.nixlore.dev>
In-Reply-To: <118057@nixpkgs.nixlore.dev>
References: <118057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118057#issuecomment-894740934
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 118057` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package built:
> 
> Did quick binary tests as well. `protoc-gen-go` runs fine, but `generate-alias` panics for me. I wonder how the bot sees a 0 exit status there. But also not sure if any of this is an issue at all, could be normal behaviour.

the panic isn't an regression therefore merging
