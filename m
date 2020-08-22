From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runwayml: 0.10.20 -> 0.14.3
Date: Sat, 22 Aug 2020 14:30:00 +0000
Message-ID: <94855.c678647878@nixpkgs.nixlore.dev>
In-Reply-To: <94855@nixpkgs.nixlore.dev>
References: <94855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94855#issuecomment-678647878
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous and this version fails to start for me, so I can't test it. The error is
```
** (process:30837): ERROR **: 14:24:58.568: bind: g_dir_open: No such file or directory
[1]    30835 trace trap (core dumped)  result/bin/runwayml
```

Which is the same error I got for steam before https://github.com/NixOS/nixpkgs/pull/94442 switched steam to the new `buildFHSUserEnvBubblewrap`. So I believe this should be fixed once `appimageTools` are switched to that as well.

But anyways, as long as the update works for you that's fine. Do you maybe want to update the PR to 0.14.3 which has since been released? I can merge it when ready.
