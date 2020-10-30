From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kmail is broken on master
Date: Fri, 30 Oct 2020 16:04:06 +0000
Message-ID: <102167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102167
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Run-time fatal error.

**To Reproduce**
```
$ kmail
```
starts the program but results in a dialog that says
```
The Email program encountered a fatal error and will terminate now.
The error was:
Unable to obtain agent type ''.
```

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Nixpkgs at d420c85a5593866939e5fe72ee9396bbf271bc92

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: `kmail`
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102167
