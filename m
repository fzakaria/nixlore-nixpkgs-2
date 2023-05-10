From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move apache-airflow out of python package set
Date: Wed, 10 May 2023 23:21:40 +0000
Message-ID: <231187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231187
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Apache airflow is an application, the package set is intended for libraries.

### Expected behavior
The application should live elsewhere in the repo tree and use `buildPythonApplication` so it can rely on `packageOverrides` to get the package version it requires.

### Notify maintainers
@ingenieroariel 
@bhipple 
@gbpdt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231187
