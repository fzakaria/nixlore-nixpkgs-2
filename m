From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwatch: 0.3.6 -> 0.3.7
Date: Fri, 08 Jul 2022 13:47:26 +0000
Message-ID: <180268.c1179009828@nixpkgs.nixlore.dev>
In-Reply-To: <180268@nixpkgs.nixlore.dev>
References: <180268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180268#issuecomment-1179009828
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    # prefix, because just "0.3.6' causes the download to silently fail:
    # $ curl -v https://github.com/blacknon/hwatch/archive/0.3.6.tar.gz
    # ...
    # < HTTP/2 300
    # ...
    # the given path has multiple possibilities: #<Git::Ref:0x00007fbb2e52bed0>, #<Git::Ref:0x00007fbb2e52ae40>
```
Remove `src.rev` comment. (Too noisy.)
