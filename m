From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: 0.0.16 -> 0.0.17
Date: Sun, 08 Oct 2023 06:02:11 +0000
Message-ID: <259677.c1751931342@nixpkgs.nixlore.dev>
In-Reply-To: <259677@nixpkgs.nixlore.dev>
References: <259677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259677#issuecomment-1751931342
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ❯ uiua init
> 
> ❯ uiua run main.ua
> "Hello, World!"
> ```

Add a `passthru.tests.run` ? :)

Check the `hello` package for how to do it, just inline it instead of using a separate file like it does.
