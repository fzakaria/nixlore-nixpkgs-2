From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.afdko:_3.5.0_=E2=86=92_3.5.1?=
Date: Tue, 06 Oct 2020 14:48:15 +0000
Message-ID: <98158.c704321117@nixpkgs.nixlore.dev>
In-Reply-To: <98158@nixpkgs.nixlore.dev>
References: <98158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98158#issuecomment-704321117
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is broken due to a flaky (date dependent) test.  See https://github.com/adobe-type-tools/afdko/pull/1232.  Maybe we can either revert this or add a patch from the aforementioned PR?
