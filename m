From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: replace name with pname&version
Date: Tue, 22 Mar 2022 21:48:53 +0000
Message-ID: <165275.c1075676914@nixpkgs.nixlore.dev>
In-Reply-To: <165275@nixpkgs.nixlore.dev>
References: <165275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165275#issuecomment-1075676914
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked out staging at 9d35f2cd19ca78c6d6d0dcf290e6f2837630d6a1 and built baobab. It was successful.

```
[davidak@gaming:~/code/nixpkgs]$ nix build -f . baobab
waiting for locks or build slots...
[478 built, 469 copied (4014.5 MiB), 1877.6 MiB DL]
```

I also did not see the `attribute 'terminal' missing` error.

So it looks like this change breaks every affected package. I have no idea why.
