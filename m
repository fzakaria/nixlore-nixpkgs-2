From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Sun, 18 Oct 2020 21:15:10 +0000
Message-ID: <101034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Hydrus](https://github.com/hydrusnetwork/hydrus): "A personal booru-style media tagger that can import files and tags from your hard drive and popular websites. Content can be shared with other users via user-run servers."

#### Closes #96572
___
Related: `imgbrd-grabber <https://github.com/Bionus/imgbrd-grabber>` via #67632.

Basic navigation, settings changes, etc., can be tested by following the instructions [here](https://hydrusnetwork.github.io/hydrus/help/server.html).
I am able to run both the client and server, create an initial superuser account, and verify the connection via `services` -> `review services` -> `remote`
___

###### Things done
- Add `hydrus` to `pythonPackages`
- Add `hydrus` to `all-packages`
- Patch binaries (e.g. `swfrender`, etc. -- normally found in [bin](https://github.com/hydrusnetwork/hydrus/tree/4320d0ce95599d79f5c3475ea1c6329472bedc87/bin)) to use binaries sourced from `nixpkgs`
___
cc @deliciouslytyped @rendeko

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101034
base-commit: 77d5e86ae42e7739b53c028baaefdb00397aa08c
