From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vanity-hash: init at 2020-02-26
Date: Tue, 18 Aug 2020 09:00:37 +0000
Message-ID: <95717.c675355461@nixpkgs.nixlore.dev>
In-Reply-To: <95717@nixpkgs.nixlore.dev>
References: <95717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95717#issuecomment-675355461
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me:

```
$ git-vanity-hash find cafe
Found hash: cafea47ad24a44f3a597bed4926a3bf3dba5e3a9

$ git-vanity-hash find beef
Found hash: beef53bfef9cf61c460f75f1441979879697f1aa

$ git-vanity-hash find feed
Found hash: feed66c97bfba4858e07a3acc8904220a0521f0e
```
