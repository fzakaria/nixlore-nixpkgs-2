From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: add extraPreStart option
Date: Sun, 06 Jun 2021 00:46:39 +0000
Message-ID: <125715.c855317232@nixpkgs.nixlore.dev>
In-Reply-To: <125715@nixpkgs.nixlore.dev>
References: <125715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125715#issuecomment-855317232
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> systemd.services.bind.preStart = ''
>   # extra stuff here
> '';
> ```;
> 
> Is that not adequate? Or you think there are enough use cases that are popular enough to warrant an option?
> ```

it's from a discussion on matrix. And I'm not sure how mkMerge handles `types.lines`
