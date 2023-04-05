From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq fails to open external links
Date: Wed, 05 Apr 2023 16:45:27 +0000
Message-ID: <218471.c1497812254@nixpkgs.nixlore.dev>
In-Reply-To: <218471@nixpkgs.nixlore.dev>
References: <218471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218471#issuecomment-1497812254
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@heinwol could you check if your installed logseq is now using electron?


Mine does (using master, which has https://github.com/NixOS/nixpkgs/pull/223625 merged into it)
```bash
$ grep electron $(which logseq)
exec "/nix/store/s1fcc5w9k5lp57asqm6d7n1jmvviz9hy-electron-23.1.1/bin/electron"  /nix/store/8cm0dw9mg9rqdgxcbr2jfhavjl48rs8j-logseq-0.9.1/share/logseq/resources/app "$@"
```
