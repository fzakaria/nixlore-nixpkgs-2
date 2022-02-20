From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ejabberd: not compiled with sqlite support
Date: Sun, 20 Feb 2022 23:43:04 +0000
Message-ID: <161126.c1046348130@nixpkgs.nixlore.dev>
In-Reply-To: <161126@nixpkgs.nixlore.dev>
References: <161126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161126#issuecomment-1046348130
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it does not support postgresql, either.

```
Feb 21 07:30:24 tl ejabberdctl[76671]: 2022-02-21 07:30:24.940289+08:00 [critical] Failed to start Erlang application 'p1_pgsql': no such file or directory: p1_pgsql.app. This usually means that ejabberd or Erlang was compiled/installed incorrectly.
```
