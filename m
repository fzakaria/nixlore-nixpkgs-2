From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frogatto: mark broken
Date: Mon, 27 Feb 2023 21:18:00 +0000
Message-ID: <218678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218678
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

frogatto: mark broken

> error: 'std::binder2nd<_Operation> std::bind2nd(const _Operation&, const _Tp&) [with _Operation = equal_to<char>; _Tp = char]' is deprecated: use 'std::bind' instead []8;;

logs: https://termbin.com/01oc

It is broken at master. I'm only reporting package is broken for lowering noise in downstream builds.
I have no interest in this package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218678
base-commit: 84e04bd391dc4f47cdc600fbe850ed26a27cc286
