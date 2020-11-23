From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xteddy: fix src
Date: Mon, 23 Nov 2020 09:09:19 +0000
Message-ID: <104657.c732027905@nixpkgs.nixlore.dev>
In-Reply-To: <104657@nixpkgs.nixlore.dev>
References: <104657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104657#issuecomment-732027905
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `nixpkgs-review` sees this as a noop, since it complains when I try to explicitly build `xteddy`

```
[nix-shell:~/nixpkgs/nixpkgs]$ nixpkgs-review pr --post-result 104657 -p xteddy
The following packages specified with `-p` are not rebuild by the pull request
xteddy
```
