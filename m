From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baloo on plasma5 indexes /nix and exclude list is not preserved
Date: Wed, 30 Sep 2020 16:45:57 +0000
Message-ID: <99120.c701510613@nixpkgs.nixlore.dev>
In-Reply-To: <99120@nixpkgs.nixlore.dev>
References: <99120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99120#issuecomment-701510613
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excluding folders does work if I pick a folder inside `$HOME`. I suspect that Baloo is ignoring excluded folders which are not in any included folder. I can't find the code in Baloo that would do this, though, because the whole codebase is a mess of redirections. Actually, Baloo reports for me that it is not indexing files in `/nix`.

@x61s Could you run this command and report its output?

```
balooctl config ls includeFolders
```
