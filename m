From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] qt6: 6.4.3 -> 6.5.0
Date: Fri, 07 Apr 2023 21:21:35 +0000
Message-ID: <224469.c1500658076@nixpkgs.nixlore.dev>
In-Reply-To: <224469@nixpkgs.nixlore.dev>
References: <224469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224469#issuecomment-1500658076
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

copyq upstream pr https://github.com/hluk/CopyQ/pull/2324

builds but i get

```
ERROR: Cannot load library /nix/store/13sxagadpsf3m26cn169gjd62rgabgnn-CopyQ-6.4.0/lib/copyq/plugins/libitemtags.so: (/nix/store/13sxagadpsf3m26cn169gjd62rgabgnn-CopyQ-6.4.0/lib/copyq/plugins/libitemtags.so: undefined symbol: _ZrsR11QDataStreamR7Command)
```

when launching but the program seems to work ok regardless.
