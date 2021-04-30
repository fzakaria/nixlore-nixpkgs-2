From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cbc` should use multiple outputs
Date: Fri, 30 Apr 2021 01:19:19 +0000
Message-ID: <121220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121220
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Currently `cbc` package includes headers, binaries and libraries all in one output. This makes the closure size quite large if we only care about the libraries.

**Notify maintainers**
@edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121220
