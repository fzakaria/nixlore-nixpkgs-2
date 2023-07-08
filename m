From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable EFI_ZBOOT for generic compression support
Date: Sat, 08 Jul 2023 12:55:45 +0000
Message-ID: <239721.c1627244737@nixpkgs.nixlore.dev>
In-Reply-To: <239721@nixpkgs.nixlore.dev>
References: <239721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239721#issuecomment-1627244737
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we also need to change the `target` here to `bzImage` (or `zImage` ?):
> 
> https://github.com/NixOS/nixpkgs/blob/df708463c90db17e8e5984b4ff98094f791622eb/lib/systems/platforms.nix#L379

Yeah, actually, I am planning for a bigger refactor of that.
