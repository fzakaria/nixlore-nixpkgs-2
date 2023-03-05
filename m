From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: enable more features
Date: Sun, 05 Mar 2023 20:25:07 +0000
Message-ID: <218934.c1455195614@nixpkgs.nixlore.dev>
In-Reply-To: <218934@nixpkgs.nixlore.dev>
References: <218934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218934#issuecomment-1455195614
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be the fourth(?) attempt at enabling the postgres JIT. Please see previous PRs #124804, #150801 and probably more. cc @andir @abbradar @RaitoBezarius @marsam

Thank you for the triage, I suggest we try to get #150801 in shape, @poscat0x04 if that's okay with you, this should take care of the JIT part of this PR.

Then, we can examine the rest separately.

I can already tell unfortunately this PR has troubles with the WAL receiver test, see https://github.com/NixOS/nixpkgs/pull/218934/checks?check_run_id=11676876625
