From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Thu, 25 Mar 2021 15:05:29 +0000
Message-ID: <117578.c806913778@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-806913778
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to debug with `pamtester`, but I wasn't able to reproduce the issue. If needed, install `pamtester` (e.g., `nix-shell -p pamtester`). Then (replace `jluttine` with your username):

```
$ sudo -u nginx pamtester nginx jluttine authenticate
Password:
pamtester: successfully authenticated
```

So, this works, but not when trying to authenticate via web browser..
