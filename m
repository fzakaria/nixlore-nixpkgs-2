From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/krb5: cleanup, fix and RFC42-ify
Date: Tue, 12 Dec 2023 01:13:42 +0000
Message-ID: <243169.c1851147896@nixpkgs.nixlore.dev>
In-Reply-To: <243169@nixpkgs.nixlore.dev>
References: <243169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243169#issuecomment-1851147896
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally usually I'd also put it there because it really doesn't hurt to have it and it's like 5 extra lines which does a great deal for external extensibility of the module. I've been hit by it missing a couple times already in other modules...

But I feel like now with the addition of `include` being properly supported (thanks @h7x4!) that should cover all use cases of extraConfig while being way less sketchy (in terms of merge order potentially changing the meaning of the file contents).
