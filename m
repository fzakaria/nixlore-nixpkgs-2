From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensearch-cli cannot find java "in bundled sdk"
Date: Sat, 10 Jun 2023 15:31:21 +0000
Message-ID: <237057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237057
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```console
# opensearch-cli  --help
could not find java in bundled jdk at /nix/store/149bqp23jjml2mngdvw9alamf0znsg1r-opensearch-2.7.0/jdk/bin/java
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up opensearch
2. Try to run `opensearch-cli`

### Expected behavior
The CLI should be working.

### Additional information

After symlinking `jre_headless` into `$out/jdk` I get
```
# opensearch-cli  --help
Error: Could not find or load main class 
Caused by: java.lang.ClassNotFoundException: 
```
### Notify maintainers

@shyim

### Metadata
nixos-23.05/nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237057
