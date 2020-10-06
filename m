From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mblaze: 0.5.1 -> 1.0
Date: Tue, 06 Oct 2020 14:21:03 +0000
Message-ID: <99628.r503018412@nixpkgs.nixlore.dev>
In-Reply-To: <99628@nixpkgs.nixlore.dev>
References: <99628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99628#pullrequestreview-503018412
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, looks good to me. It seems that these program need to be properly wrapped or patched:
```
$ wrapit `realpath results/mblaze/bin/mscan`
mscan: spawning pager 'less -R': No such file or directory
could not read sequence '/home/daniel/.mblaze/seq': No such file or directory
```
But that can be done in a separate PR.

Result of `nixpkgs-review pr 99628` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mblaze

Reviewed-by: danieldk <danieldk@users.noreply.github.com>
