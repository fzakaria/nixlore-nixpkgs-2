From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin update disabler no longer functional
Date: Sun, 06 Mar 2022 15:09:50 +0000
Message-ID: <163019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163019
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

firefox-bin just tried to update itself. `usr/lib/firefox-bin-97.0.2/distribution/policies.json` is empty:
```
{"policies":{}}
```
### Notify maintainers

@tekeri @taku0 @lovesegfault

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163019
