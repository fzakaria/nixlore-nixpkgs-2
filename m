From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: remove `promptInit` in favor of `interactiveShellInit`
Date: Thu, 13 Jan 2022 21:59:20 +0000
Message-ID: <133161.c1012549098@nixpkgs.nixlore.dev>
In-Reply-To: <133161@nixpkgs.nixlore.dev>
References: <133161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133161#issuecomment-1012549098
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked NixOS options:
promptInit: https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=promptInit
interactiveShellInit: https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=interactiveShellInit

As you can see `promptInit` and `interactiveShellInit` are present for the 3 popular shells `bash` `zsh` and `fish` and it makes sense to keep those options in sync. Now if `promptInit` should be removed from `fish` can the same be done for `bash` and `zsh`?

I think that the options should be consistent to not make shell tranzitioning a pain-in-the-ass
