From: "SamirHafez" <SamirHafez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rescuetime: add an updateScript
Date: Wed, 25 Nov 2020 17:43:10 +0000
Message-ID: <104918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104918
X-GitHub-Login: SamirHafez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `updateScript` would allow automation tools to update this package without human intervention

###### Things done
```
$ nix-shell maintainers/scripts/update.nix --argstr package rescuetime

Going to be running update for following packages:
 - rescuetime-2.16.4.2

Press Enter key to continue...

Running update for:
 - rescuetime-2.16.4.2: UPDATING ...
 - rescuetime-2.16.4.2: DONE.

Packages updated!
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104918
base-commit: 4196aa9660a3168ef28dd783a0fff4e11695506e
