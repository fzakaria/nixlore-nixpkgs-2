From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Mon, 03 Apr 2023 15:05:22 +0000
Message-ID: <224457.c1494498318@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1494498318
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**LLVM** : AFAIK, we are still working towards ~four things:

- [ ] Remove unneeded LLVM versions: https://github.com/NixOS/nixpkgs/issues/44372
- [x] Unify llvmPackages_15 and llvmPackages_git code:
   - https://github.com/NixOS/nixpkgs/pull/222901
   - https://github.com/NixOS/nixpkgs/pull/222902
   - https://github.com/NixOS/nixpkgs/pull/222903
   - https://github.com/NixOS/nixpkgs/pull/222894
- [x] Introduce llvmPackages_16: https://github.com/NixOS/nixpkgs/pull/223282 -- needed for next version of Chromium M113, planned for 2nd of May, already in beta.
- [ ] Upgrade `latest` to 15: https://github.com/NixOS/nixpkgs/pull/213202

Of which, 1 is really a blocker: `llvmPackages_16` introduction.
