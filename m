From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.MathCalcParser: mark as broken
Date: Fri, 22 Sep 2023 10:45:54 +0000
Message-ID: <256661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256661
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it hasn't succeeded for several months:
https://hydra.nixos.org/job/nixpkgs/trunk/perl536Packages.MathCalcParser.x86_64-linux/all 
https://hydra.nixos.org/job/nixpkgs/trunk/perl538Packages.MathCalcParser.x86_64-linux/all

And I also caught the build eating lots of RAM, like 50G. That can cause issues for other builds running alongside.

_The usual checklist doesn't really apply here._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256661
base-commit: a89575ac740e54d52671e14e54e910333e1aa17a
