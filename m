From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tree-sitter.builtGrammars.tree-sitter-typst
Date: Mon, 09 Oct 2023 09:30:59 +0000
Message-ID: <259946.c1752644313@nixpkgs.nixlore.dev>
In-Reply-To: <259946@nixpkgs.nixlore.dev>
References: <259946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259946#issuecomment-1752644313
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get a different error though:
```
atching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
src/scanner.c:1657:3: warning: declaration does not declare anything [-Wmissing-declarations]
                UNREACHABLE();
                ^~~~~~~~~~~~~
src/scanner.c:65:23: note: expanded from macro 'UNREACHABLE'
#define UNREACHABLE() void
                      ^~~~
src/scanner.c:1705:6: error: expected expression
                                        UNREACHABLE();
                                        ^
src/scanner.c:65:23: note: expanded from macro 'UNREACHABLE'
#define UNREACHABLE() void
                      ^
src/scanner.c:1711:5: warning: declaration does not declare anything [-Wmissing-declarations]
                                UNREACHABLE();
                                ^~~~~~~~~~~~~
src/scanner.c:65:23: note: expanded from macro 'UNREACHABLE'
#define UNREACHABLE() void
                      ^~~~
src/scanner.c:1716:2: warning: declaration does not declare anything [-Wmissing-declarations]
        UNREACHABLE();
        ^~~~~~~~~~~~~
src/scanner.c:65:23: note: expanded from macro 'UNREACHABLE'
#define UNREACHABLE() void
                      ^~~~
src/scanner.c:2288:4: warning: declaration does not declare anything [-Wmissing-declarations]
                        UNREACHABLE();
                        ^~~~~~~~~~~~~
src/scanner.c:65:23: note: expanded from macro 'UNREACHABLE'
#define UNREACHABLE() void
                      ^~~~
4 warnings and 1 error generated.
```

(On aarch64-darwin)
