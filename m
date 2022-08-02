From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kmymoney:_5.1.1_=E2=86=92_5.1.3?=
Date: Tue, 02 Aug 2022 12:37:59 +0000
Message-ID: <183973.c1202441981@nixpkgs.nixlore.dev>
In-Reply-To: <183973@nixpkgs.nixlore.dev>
References: <183973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183973#issuecomment-1202441981
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, @aidalgol, your changes seem to have solved the remaining issues:
```
Loading "/nix/store/xgfc5pdnjpm18xi3f0pcc0nbnlm101qp-kmymoney-5.1.3/lib/qt-5.15.5/plugins/kmymoney/woob.so"
Python interpreter found: 3.10.5 (main, Jun  6 2022, 12:05:50) [GCC 11.3.0]
Saved a copy of the embedded :/plugins/woob/kmymoneywoob.py script as "/run/user/1000/kmymoneyImGAhg.py"
Attempt to load the "kmymoneyImGAhg" Python module from "/run/user/1000"
The dependency 'sys' Python module loaded successfully
The 'path' Python variable loaded successfully
"kmymoneyImGAhg" Python module loaded successfully
Plugins: woob loaded
```

This package currently has no maintainers listed. Would you be willing to maintain it together with me, @aidalgol?
