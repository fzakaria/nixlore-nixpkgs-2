From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: test executables with timeout?
Date: Tue, 13 Oct 2020 18:00:24 +0000
Message-ID: <100431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100431
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Often we do not know whether an executable functions. We could run it in the `checkPhase`, but it needs to terminate as well.

Maybe we should test executables by running them briefly with `timeout`. This would especially be helpful to detect run-time issues with applications that use a search path for dependencies, such as Qt or Python. It could be implemented as a hook and feature an `includeList` or `excludeList` for specific executables in a derivation.

cc @doronbehar @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100431
