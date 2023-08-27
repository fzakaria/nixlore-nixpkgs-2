From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather-wallet: init at 2.1.0
Date: Sun, 27 Aug 2023 19:49:44 +0000
Message-ID: <186382.c1694746715@nixpkgs.nixlore.dev>
In-Reply-To: <186382@nixpkgs.nixlore.dev>
References: <186382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186382#issuecomment-1694746715
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash problems mentioned here might be a bug. Check out:
- issue: #240797
- candidate fix: #249733

This may be tractable once those land (and I guess this case may also help validate and thus speed up the fix)?
