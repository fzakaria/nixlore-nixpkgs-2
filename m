From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] linux: remove 5.18
Date: Mon, 14 Nov 2022 11:26:35 +0000
Message-ID: <191774.c1313533651@nixpkgs.nixlore.dev>
In-Reply-To: <191774@nixpkgs.nixlore.dev>
References: <191774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191774#issuecomment-1313533651
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got this upgrading a NixOS 22.05 machine:
```
error: linux 5.18 was removed because it reached its end of life upstream
```

IMHO we should not remove kernels on stable branches. It defeats the purpose of a stable branch if packages disappear.
