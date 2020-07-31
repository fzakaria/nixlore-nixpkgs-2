From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 4.9.3 -> 5.0
Date: Fri, 31 Jul 2020 08:07:41 +0000
Message-ID: <94221.r458990684@nixpkgs.nixlore.dev>
In-Reply-To: <94221@nixpkgs.nixlore.dev>
References: <94221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94221#pullrequestreview-458990684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

not sure why some of these depend on nano, but 
diff LGTM
launches fine

```
https://github.com/NixOS/nixpkgs/pull/94221
1 package marked as broken and skipped:
rssh

2 packages blacklisted:
tests.nixos-functions.nixos-test tests.nixos-functions.nixosTest-test

13 packages built:
cabal2nix crip cvs cvs2svn cvs_fast_export cvsps cvsq dep2nix nano nix-prefetch-cvs nix-prefetch-scripts nix-update-source reposurgeon
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
