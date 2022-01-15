From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages, coq: remove liblgtk
Date: Sat, 15 Jan 2022 23:17:49 +0000
Message-ID: <155155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155155
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in the process of removing `ocamlPackages.lablgtk` because it depends on `libglade`, which is about to be removed. I managed to handle most dependents but for `coq` I need your help. I see that it depends on both `lablgtk` and `lablgtk3` with some heavy version gating. Please help me removing the `lablgtk` dependency. This probably means that we will have to drop support for some older `coq` versions, but I'm not sure.

@roconnor @thoughtpolice @vbgl @Zimmi48

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155155
