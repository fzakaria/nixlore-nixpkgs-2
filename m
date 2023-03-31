From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 02:34:10 +0000
Message-ID: <224008.c1491209715@nixpkgs.nixlore.dev>
In-Reply-To: <224008@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#issuecomment-1491209715
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasew Which of bash/fish/zsh have you tested and on what platforms?

Bash on linux

BTW I was able to succeed in ZSH by running these commands before the complete -C thing

```
autoload -Uz compinit bashcompinit
compinit
bashcompinit
```
