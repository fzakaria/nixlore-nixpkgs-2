From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Fri, 28 Jan 2022 12:44:39 +0000
Message-ID: <156752.c1024180691@nixpkgs.nixlore.dev>
In-Reply-To: <156752@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#issuecomment-1024180691
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the whole store path regexing approach is seems a bit fragile

how about using the entire kernel package name and omitting "kernel" from the string then? We wouldn't even need the fallback behaviour then.
