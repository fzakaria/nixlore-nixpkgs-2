From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 105: atomicparsley-20210124.204813.840499f: 2 advisories [9.8]
Date: Mon, 16 Aug 2021 15:07:44 +0000
Message-ID: <133947.c899587195@nixpkgs.nixlore.dev>
In-Reply-To: <133947@nixpkgs.nixlore.dev>
References: <133947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133947#issuecomment-899587195
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of this was fixed in `20210715.151551.e7ad03a` (via [d72ccf0](https://github.com/wez/atomicparsley/commit/d72ccf06c98259d7261e0f3ac4fd8717778782c1)) but there's another [bounds error fix](https://github.com/wez/atomicparsley/commit/d91c24cf27f9b17a6ede12aadf6bb15809a515df) that hasn't been released yet.

I think we should add a patch to the derivation for `20210715.151551.e7ad03a` and then backport it to 21.05.  Does that sound reasonable?
