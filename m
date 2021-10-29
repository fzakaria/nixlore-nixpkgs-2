From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libatomic.so.1 not found
Date: Fri, 29 Oct 2021 13:35:36 +0000
Message-ID: <142065.c954749928@nixpkgs.nixlore.dev>
In-Reply-To: <142065@nixpkgs.nixlore.dev>
References: <142065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142065#issuecomment-954749928
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After some further research, I found that I need specifically`libatomic.so.1`. Upon adding the package `gcc`, this issue was still not fixed. ![image](https://user-images.githubusercontent.com/49926644/139141057-64c06480-48f9-4023-8682-719206b1deb5.png)
> 
> Any help is greatly appreciated.

Have you tried `gcc.cc.lib`?
