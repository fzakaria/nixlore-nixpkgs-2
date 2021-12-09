From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chowtapemodel: unstable-2020-12-12 -> 2.10.0
Date: Thu, 09 Dec 2021 13:28:15 +0000
Message-ID: <136762.c989852783@nixpkgs.nixlore.dev>
In-Reply-To: <136762@nixpkgs.nixlore.dev>
References: <136762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136762#issuecomment-989852783
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused by [this message](https://github.com/NixOS/nixpkgs/runs/4456516581?check_suite_focus=true#step:4:142):
```
checking Nixpkgs on aarch64-darwin
```

Shouldn't it only evaluate linux, since that's what the ``platforms`` is set to?
