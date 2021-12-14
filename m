From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Consistent PATH between ctx.actions.run and ctx.actions.run_shell
Date: Tue, 14 Dec 2021 00:53:43 +0000
Message-ID: <146389.c993053940@nixpkgs.nixlore.dev>
In-Reply-To: <146389@nixpkgs.nixlore.dev>
References: <146389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146389#issuecomment-993053940
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin builds have a more straightforward failure:
```
/nix/store/3npg6a8nc5vpcyw98v085cmlz7f78kgs-bash-5.1-p12/bin/bash: line 1: cat: command not found
```
