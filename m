From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_meson:_0.54.2_=E2=86=92_0.55.0?=
Date: Mon, 03 Aug 2020 21:25:53 +0000
Message-ID: <93011.c668249630@nixpkgs.nixlore.dev>
In-Reply-To: <93011@nixpkgs.nixlore.dev>
References: <93011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93011#issuecomment-668249630
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the commit in question: https://github.com/mesonbuild/meson/commit/245d659522fd73857bf7f4e83bd572d9cdcd7469

Here is the list of known dependencies: https://github.com/mesonbuild/meson/blob/24227a95531b21a04bf2514a5b8f61ae29d47043/mesonbuild/dependencies/__init__.py#L41-L89

We care about those that use/extend `ConfigToolDependency` class, which is quite a few. Maybe we could find all `*-config` programs on `PATH` and add them to cross file.
