From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Fri, 07 Aug 2020 16:58:18 +0000
Message-ID: <94444.c670613419@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-670613419
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this issue as the segfault is resolved (at least if one drops the old `mesa` override or after 9febe2f8fcf302b98643ea035824ba82b1b28d29 lands in `nixos-unstable`).

@MatthewCroughan Unfortunately your log doesn't provide much useful information. Feel free to ~~open a new issue~~ (edit: probably #94315) (it's another issue that doesn't result in a segfault) if you want to track this problem (but the current log won't be sufficient and this might only be a temporary problem due to "incompatible" versions (mesa+chromium)).
