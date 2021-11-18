From: "jfchevrette" <jfchevrette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.onebuddy: init at 2021-04-01
Date: Thu, 18 Nov 2021 23:59:12 +0000
Message-ID: <146450.c973486543@nixpkgs.nixlore.dev>
In-Reply-To: <146450@nixpkgs.nixlore.dev>
References: <146450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146450#issuecomment-973486543
X-GitHub-Login: jfchevrette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chuahou I used the following from master. My token pas `public_repo` access only
```
GITHUB_API_TOKEN=ghp_foo ./pkgs/misc/vim-plugins/update.py
```

I just rebased on top of master and updated the vimPlugins update commit by re-running the above and then re-applied the new `onebuddy` package on top. Does this look better now? Hopefully I did not mess something up I'm fairly new to this :)
