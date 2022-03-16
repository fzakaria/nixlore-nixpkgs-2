From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Reexec when using flakes
Date: Wed, 16 Mar 2022 15:36:32 +0000
Message-ID: <153981.r911850578@nixpkgs.nixlore.dev>
In-Reply-To: <153981@nixpkgs.nixlore.dev>
References: <153981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153981#pullrequestreview-911850578
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try to reproduce this issue? https://github.com/NixOS/nixpkgs/issues/144811

Basically do something like this:

```
$ cd /run/opengl-driver
$ sudo nixos-rebuild switch
```

And see if it causes the same issue?

Asking this because we recently removed something similar from the code: https://github.com/NixOS/nixpkgs/pull/150065
