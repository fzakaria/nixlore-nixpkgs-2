From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linkerd: mark as broken
Date: Sun, 09 May 2021 13:01:13 +0000
Message-ID: <122341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122341
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"linkerd" builds but does not output a working application.

Related Issue: #113218

My failed fixing attempt:
https://github.com/superherointj/nixpkgs/tree/package-linkerd-stable-2.9.5

Needs help on how to structure the buildGoModule derivation to handle 'go generate' (as is required by package).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122341
base-commit: f2b0cf014a88ddf729be5fdd4c3c0ec7a42e9c9d
