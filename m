From: "arjuns500" <arjuns500@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dart logs "Unable to find DartDev snapshot."
Date: Sun, 15 Nov 2020 12:08:11 +0000
Message-ID: <103897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103897
X-GitHub-Login: arjuns500
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When the dart command is run, it only
says:
> Unable to find DartDev snapshot.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `flutter-stable`.
2. Run `dart` in the terminal.


**Expected behavior**
Dart logs the help message and exits.

**Additional context**
This problem only arises when using `dart` in the path.
If I manually navigate to the dart-sdk folder, the dart command works.
Also, manually installing the flutter sdk outside of nix OR installing `dart` works.

When running a dart file, dart succeeds.

**Notify maintainers**
@babariviere 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.128-microsoft-standard, Ubuntu, 20.04.1 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(arjun): `"nixpkgs-21.03pre251181.dd1b7e377f6"`
 - nixpkgs: `/home/arjun/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103897
