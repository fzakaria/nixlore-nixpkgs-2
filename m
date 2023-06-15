From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: "coreutils" options not recognized for "du" and "ls" --block-size command
Date: Thu, 15 Jun 2023 22:04:40 +0000
Message-ID: <237975.c1593779546@nixpkgs.nixlore.dev>
In-Reply-To: <237975@nixpkgs.nixlore.dev>
References: <237975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237975#issuecomment-1593779546
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you get if you run these commands?

```bash
realpath "$(command -v du)"
realpath "$(command -v ls)"
```
