From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pymbolic: 2022.1 -> 2022.2
Date: Sat, 19 Nov 2022 08:22:57 +0000
Message-ID: <201741.r1187038505@nixpkgs.nixlore.dev>
In-Reply-To: <201741@nixpkgs.nixlore.dev>
References: <201741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201741#pullrequestreview-1187038505
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
       > /nix/store/k8y99c7fg9dc7mm358cchnv9fk4cw5ll-python3-3.9.15/lib/python3.9/ast.py:50: in parse
       >     return compile(source, filename, mode, flags,
       > E     File "/build/pymbolic-2022.2/test/test_pattern_match.py", line 33
       > E       match u:
       > E             ^
       > E   SyntaxError: invalid syntax
       > =========================== short test summary info ============================
       > ERROR test/test_pattern_match.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > =============================== 1 error in 1.10s ===============================
```
