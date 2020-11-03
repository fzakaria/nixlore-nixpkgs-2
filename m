From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please add the packages group `agdaPackages.*`
Date: Tue, 03 Nov 2020 13:31:09 +0000
Message-ID: <102630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102630
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Agda is a dependently typed programming language. To work and play with Agda, it would be better to packaging some libraries with it. Such as the Standard Library of Agda, the *PLFA* library, Agda Prelude, Cubical Agda and so on. It would be useful that name them follow the Nix convention such as `agdaPackages.std-lib`, `agdaPackages.Prelude` and so on.

The default Agda IDE is Emacs.

Special notice should be pay attention to is that when type checking those source code (or using these libraries), the current user should have the proper permissions to create an `.agdai` file under the src's folder (also the command `agda-mdoe compile`).

**Metadata**

- homepage URL: https://github.com/agda/agda-pkg (this page may help, so I will only the extra packages that I recommend to package with in the below source URL.)
- source URL: https://github.com/HoTT-Intro/Agda
- license: specify by each sub packages
- platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102630
