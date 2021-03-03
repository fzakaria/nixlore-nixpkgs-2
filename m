From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: remove win64 workaround to fix aarch64-darwin
Date: Wed, 03 Mar 2021 19:16:06 +0000
Message-ID: <114530.c789988882@nixpkgs.nixlore.dev>
In-Reply-To: <114530@nixpkgs.nixlore.dev>
References: <114530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114530#issuecomment-789988882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The aarch64 issue is not specifically mentioned, because Python 3.7 and older is not officially supported:
> 
> * [bugs.python.org/issue41100](https://bugs.python.org/issue41100)
> 
> ![image](https://user-images.githubusercontent.com/89186/109378206-80186d00-7885-11eb-82f4-90842fcb1a3c.png)
> 
> The commit I'm backporting is also from 2018, while aarch64-darwin is more of a 2020 thing:
> 
> * [python/cpython@e6b247c](https://github.com/python/cpython/commit/e6b247c8e524dbe5fc03b3492f628d0d5348bc49)

Can you link the upstream commit and maybe the issue?
