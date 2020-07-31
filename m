From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tor-browser: 9.5 -> 9.5.3
Date: Fri, 31 Jul 2020 16:11:58 +0000
Message-ID: <94019.r459294193@nixpkgs.nixlore.dev>
In-Reply-To: <94019@nixpkgs.nixlore.dev>
References: <94019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94019#pullrequestreview-459294193
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind squashing the the bump into the previous bump?

```
git rebase -i HEAD^
# switch lines if commits out of order
# change second commit from `pick` to `squash`
# save and exit
```
