From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Wed, 26 Aug 2020 17:11:47 +0000
Message-ID: <96315.r475688872@nixpkgs.nixlore.dev>
In-Reply-To: <96315@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#pullrequestreview-475688872
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage by default has `doCheck = true;`

`setuptools_scm` should be in nativeBuildInputs to avoid it being in the runtime closure

otherwise LGTM
