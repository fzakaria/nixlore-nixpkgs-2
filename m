From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document arguments for qt mkDerivation hooks
Date: Tue, 06 Jul 2021 13:29:21 +0000
Message-ID: <129437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129437
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ttuegel 
During a quick search, I didn't find any explicit information on `qmakeFlags` and I had to check the source code to see what the appropriate name even is.

- Are there any other parameters in the qt infrastructure people should know about? 
- as far as I can tell, this isn't any sort of parameter on the nix expression side, it just gets passed through mkDerivation as an environment variable, and is then used by the hook, yes?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129437
