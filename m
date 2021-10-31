From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hd-idle: package rewrite
Date: Sun, 31 Oct 2021 23:27:21 +0000
Message-ID: <143976.c955811880@nixpkgs.nixlore.dev>
In-Reply-To: <143976@nixpkgs.nixlore.dev>
References: <143976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143976#issuecomment-955811880
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, looks like a nice alternative! The only thing I think stands in the way of merging is that the [man page](https://github.com/adelolmo/hd-idle/blob/master/debian/hd-idle.8) is not installed. I think it would be nice if we could make sure it is available.

I think it should suffice to add a post install step containing something like

``` bash
installManPage debian/hd-idle.8
```
