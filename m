From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?gitlab-runner_module:_the_`dockerImage`_is_also_mandatory_for_t?= =?utf-8?q?he_=E2=80=9Cdocker+machine=E2=80=9D_executor?=
Date: Fri, 08 Jan 2021 10:32:54 +0000
Message-ID: <108759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108759
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5000e5707bcd9010669e2ad7da8042dbf68f85c7/nixos/modules/services/continuous-integration/gitlab-runner.nix#L69

This test should also add the `dockerImage` option if it is set, and the executor is “docker+machine”.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108759
