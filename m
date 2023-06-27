From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Racket doesn't build because of mesa on x86_64-darwin
Date: Tue, 27 Jun 2023 09:45:39 +0000
Message-ID: <240085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240085
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-instantiate -A racket --system x86_64-darwin
...
       error: Package ‘mesa-23.1.3’ in /home/domen/dev/nixpkgs/pkgs/development/libraries/mesa/default.nix:361 is marked as broken, refusing to evaluate.
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240085
