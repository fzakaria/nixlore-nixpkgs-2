From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assh: enable tests
Date: Mon, 11 Apr 2022 12:18:12 +0000
Message-ID: <167757.c1094979223@nixpkgs.nixlore.dev>
In-Reply-To: <167757@nixpkgs.nixlore.dev>
References: <167757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167757#issuecomment-1094979223
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ` Actual: 'exec: "ps": executable file not found in $PATH'` https://logs.nix.ci/?key=nixos/nixpkgs.167757&attempt_id=2791813c-6aaf-46ab-b9ef-31ba7170e4fb
> 
> Can we try adding ps to checkInputs?

I'll add it. But this problem doesn't happen for me (linux-x86_64). From your logs it seems to affect `x86_64-darwin`. You'd have to test it.
