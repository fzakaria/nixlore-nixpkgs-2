From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: phoronix-test-suite: the test did not produce a result
Date: Sat, 18 Mar 2023 22:39:19 +0000
Message-ID: <221910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221910
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In phoronix-test-suite at least the test unigine-heaven fails, probably others too.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `phoronix-test-suite benchmark unigine-heaven`
2. Select resolution (4 for 1920 x 1080)
3. Select fullscreen or windowed
4. Say no to save results to gain time

### Expected behavior
test runs

### Logs
```
    Would you like to save these test results (Y/n): n

Unigine Heaven 4.0:
    pts/unigine-heaven-1.6.5 [Resolution: 1920 x 1080 - Mode: Windowed - Renderer: OpenGL]
    Test 1 of 1
    Estimated Trial Run Count:    3                      
    Estimated Time To Completion: 16 Minutes [22:52 UTC] 
        Started Run 1 @ 22:37:16
        The test run did not produce a result.
        Started Run 2 @ 22:37:21
        The test run did not produce a result.
        Started Run 3 @ 22:37:25
        The test run did not produce a result.
        E: unigine-heaven: line 20: ./bin/heaven_x64: No such file or directory
```
### Notify maintainers

@davidak

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.102, NixOS, 22.11 (Raccoon), 22.11.3196.cd34d6ed7ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(aroun): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221910
