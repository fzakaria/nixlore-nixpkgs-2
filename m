From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmodelica marked as broken for years
Date: Sat, 23 Jan 2021 12:46:13 +0000
Message-ID: <110588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110588
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
openmodelica has been marked as broken since 1b56f7cbb497df74ffc078f9a6838263eb38cc43 and no attempt has been made to fix it. It also is improperly packaged, with dependencies such as autoconf, cmake, clang, among others placed in `buildInputs` instead of `nativeBuildInputs`

It still seems active, with the latest release on 2020-12-21, see https://openmodelica.org/newss/211-december-21-2020-openmodelica-1-16-2-released. So hopefully someone picks up maintenance of it.

**Notify maintainers**
@grwlf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110588
