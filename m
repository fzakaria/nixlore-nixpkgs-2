From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: remove `format = "setuptools";` as default
Date: Sat, 22 May 2021 17:27:03 +0000
Message-ID: <124051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124051
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There has been some discussion on whether to make this `format = "pyproject";` or to just infer the format from the contents of the `src`.

Breaking out #115272 into individual tasks

cc @fridh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124051
