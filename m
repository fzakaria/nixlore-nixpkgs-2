From: "samuelludwig" <samuelludwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Request: Copier
Date: Thu, 04 Nov 2021 11:54:07 +0000
Message-ID: <144602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144602
X-GitHub-Login: samuelludwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

"Library and command-line utility for rendering project templates." 

It's functionality is similar to another project called `cookiecutter`, which is available in nixpkgs, however, Copier does not share some of it's limitations. For example: you can have a template which is just a single file, where cookiecutter requires an entire nested project dir (CC _does_ have a workaround, but its a bit of a hack). This particular difference makes Copier great for things such as, say, templating .nix files (like a flake.nix) into an existing project.

(As an explicit note: The thing that makes Copier exceptionally useful compared to a command like `nix flake init -t` is that Copier provides the ability to use and prompt for _variables_ to substitute strings in the templates.)

**Metadata**

* homepage URL: https://copier.readthedocs.io/en/stable/
* source URL: https://github.com/copier-org/copier
* license: mit
* platforms: Should be able to work on whatever platforms can run Python I believe

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144602
