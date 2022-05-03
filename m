From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.hy: 1.0a3 -> 1.0a4; hy: replace it with python3Packages.hy; hyrule: init at 0.1
Date: Tue, 03 May 2022 19:08:55 +0000
Message-ID: <171432.c1116463143@nixpkgs.nixlore.dev>
In-Reply-To: <171432@nixpkgs.nixlore.dev>
References: <171432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171432#issuecomment-1116463143
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh... I think the GitHub source doesn't have the version attribute set:

```
Hy unknown using CPython(main) 3.9.12 on Linux
=> (+ 1 1)
2
=>
```

Compares this to `interpreters/hy`:

```
hy 1.0a1 using CPython(main) 3.9.12 on Linux
=>
```

Let me see if I can patch this.
