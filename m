From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] macdylibbundler: Should propagate dependency on otool
Date: Sun, 08 Nov 2020 20:31:18 +0000
Message-ID: <103163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103163
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `macdylibbundler` tool expects the `otool` to be on the PATH, so
this adds it to `propagatedBuildInputs`.

(Is this the right way? Or should this patch the source to put a full path there? Or a wrapper script? Happy to learn.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103163
base-commit: 6cea12ccff6e279f0bc1f91aa6a898d642e03320
