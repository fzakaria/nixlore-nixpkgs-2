From: "meain" <meain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl: init at 4.5.0
Date: Wed, 01 Jan 2025 04:11:36 +0000
Message-ID: <260388.c2566837347@nixpkgs.nixlore.dev>
In-Reply-To: <260388@nixpkgs.nixlore.dev>
References: <260388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260388#issuecomment-2566837347
X-GitHub-Login: meain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 260388` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
> 
> ```
> wsl> Running phase: checkPhase
> wsl> panic: runtime error: invalid memory address or nil pointer dereference [recovered]
> wsl>    panic: runtime error: invalid memory address or nil pointer dereference
> ```

I've bumped it to a newer version. I have tested this on darwin m series and seems to build now.
