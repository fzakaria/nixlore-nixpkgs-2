From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zsh prefers completions shipped with Zsh over completions shipped with installed packages
Date: Mon, 24 Oct 2022 16:12:50 +0000
Message-ID: <197502.c1289270660@nixpkgs.nixlore.dev>
In-Reply-To: <197502@nixpkgs.nixlore.dev>
References: <197502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197502#issuecomment-1289270660
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well when I saw your issue this morning I realized that I didn't have working curl completions either, and all I did was:
```
       curl
  +    curl.out
```
And they worked after a rebuild. I am on a very recent version of nixos-unstable though, so maybe this is only an issue in the stable release?
