From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammy: remove
Date: Sat, 03 Sep 2022 15:39:15 +0000
Message-ID: <189614.c1236145598@nixpkgs.nixlore.dev>
In-Reply-To: <189614@nixpkgs.nixlore.dev>
References: <189614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189614#issuecomment-1236145598
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you deprecate gammy in `nixpkgs/pkgs/top-level/aliases.nix`?

```nix
gammy = throw "'gammy' is deprecated upstream and has been replaced by 'gummy'"; 
```
