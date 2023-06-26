From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: enable EFI_ZBOOT for generic compression support
Date: Mon, 26 Jun 2023 16:12:40 +0000
Message-ID: <239721.c1607803458@nixpkgs.nixlore.dev>
In-Reply-To: <239721@nixpkgs.nixlore.dev>
References: <239721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239721#issuecomment-1607803458
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we also need to change the `target` here to `bzImage` (or `zImage` ?):

https://github.com/NixOS/nixpkgs/blob/df708463c90db17e8e5984b4ff98094f791622eb/lib/systems/platforms.nix#L379
