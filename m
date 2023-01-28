From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add llvm packages 15
Date: Sat, 28 Jan 2023 01:41:43 +0000
Message-ID: <209536.c1407247675@nixpkgs.nixlore.dev>
In-Reply-To: <209536@nixpkgs.nixlore.dev>
References: <209536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209536#issuecomment-1407247675
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building lldb on Darwin x86_64. I have patches which will likely fix the two issues mentioned in @misuzu's comment. They will take a while to build on my old laptop though. See attached:

* [0001-llvmPackages_15.lldb-work-around-missing-CPU_SUBTYPE.patch.txt](https://github.com/NixOS/nixpkgs/files/10524268/0001-llvmPackages_15.lldb-work-around-missing-CPU_SUBTYPE.patch.txt)
* [0002-Libsystem-add-missing-include-file-bsm-audit_session.patch.txt](https://github.com/NixOS/nixpkgs/files/10524266/0002-Libsystem-add-missing-include-file-bsm-audit_session.patch.txt)

EDIT: My Libsystem patch doesn't work yet. I'll continue working on it.

EDIT: The lldb patch doesn't work either. 🙈 I'll fix it.
