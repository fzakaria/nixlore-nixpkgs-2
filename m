From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Fri, 07 Jul 2023 00:34:50 +0000
Message-ID: <241992.c1624473900@nixpkgs.nixlore.dev>
In-Reply-To: <241992@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1624473900
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting some issues with running beeper right now:

```
nixos/nixpkgs git:(jc/beeper*)./result/usr/bin/beeper
[0706/172620.371544:ERROR:icu_util.cc(240)] Invalid file descriptor to ICU data received.
[1]    821388 trace trap (core dumped)  ./result/usr/bin/beeper
```

Open to suggestions if anyone knows more about this 😄
