From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Sat, 05 Nov 2022 09:23:57 +0000
Message-ID: <170466.c1304455745@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1304455745
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get at least:

```
$ ./result/bin/tokodon 
Loading any accounts from settings.
Cannot mix incompatible Qt library (5.15.3) with this library (5.15.5)
segfault
```

I guess we're at a point where we should open issues in their bugtracker, don't you think?
