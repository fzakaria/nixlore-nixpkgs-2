From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] os-specific/linux: deprecate phases
Date: Tue, 03 Aug 2021 12:47:17 +0000
Message-ID: <132443.r721152447@nixpkgs.nixlore.dev>
In-Reply-To: <132443@nixpkgs.nixlore.dev>
References: <132443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132443#pullrequestreview-721152447
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `apparmor-kernel-patches: deprecate phases` [commit](28390562062f77b572cefe4a9b1295f6e9f9f375) LGTM, though I'm not using `apparmor-kernel-patches` AFAIK.

Regarding @rmcgibbo's review, AppArmor is `gpl2Only` [AFAICS](https://gitlab.com/apparmor/apparmor/-/blob/master/LICENSE) and `libapparmor` `lgpl2Only`:
The [README](https://gitlab.com/apparmor/apparmor/-/blob/master/README.md) says:
```
The AppArmor kernel module and accompanying user-space tools are
available under the GPL license (the exception is the libapparmor
library, available under the LGPL license, which allows change_hat(2)
and change_profile(2) to be used by non-GPL binaries).
```

Reviewed-by: ju1m <ju1m@users.noreply.github.com>
