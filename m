From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDL for emscripten: emscriptenPackages.SDL2
Date: Mon, 11 Oct 2021 09:33:59 +0000
Message-ID: <141246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141246
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I am building some project with Nix that requires `em++ -USE_SDL=2`. This causes Emscripten to download SDL, which breaks the sandbox rules of not using the internet.

If I understand correctly, `empscriptenPackages` is the way to provide these dependencies locally so emscripten does not go online to fetch them and be hermetic. SDL2 seems to be missing there. Or am I missing something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141246
