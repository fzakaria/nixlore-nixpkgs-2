From: "Cmdv" <Cmdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alternative solutions to building ghc compiler from scratch?
Date: Wed, 03 Feb 2021 09:29:18 +0000
Message-ID: <111721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111721
X-GitHub-Login: Cmdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When using nix with Haskell, if the project I invoke isn't using a version of ghc I've already built via nix. Then the whole process has to happen again. Unfortunately for my self I'm on MacOs and this process can take 6-8 hours! 😞

(Also with only 2 versions of ghc & 4-5 projects, it's taken up 115gig of hard drive space 😨 )

### Question
Is there an alternate way of achieving quicker build times or could it instead just pull down a pre compiled ghc?
Hopefully my question isn't too naive, I've tried looking for a solution through other peoples projects, blog posts, FP slack etc, but to no avail.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111721
