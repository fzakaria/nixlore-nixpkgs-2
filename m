From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] paperless-ngx: remove unused build input
Date: Sun, 23 Oct 2022 09:20:01 +0000
Message-ID: <197345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197345
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit msg
Package `libmysqlclient` is required for MySQL support.

Because it is not a Python package, adding it to `propagatedBuildInputs` has no effects on the build output or service runtime behavior.

It could be added to `path` instead, but because we're only supporting and testing postgresql suppport in NixOS, we should leave it out.

#### Discussion
The pkg was added in https://github.com/NixOS/nixpkgs/commit/e79ac5627518c17a194e44f0a9452de4fbecce56

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197345
base-commit: c17cba12e7b3d06dbefa81e7bdce8960346ff911
