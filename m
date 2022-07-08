From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: "Extensions have been modified on disk. Please reload the window."
Date: Fri, 08 Jul 2022 15:45:57 +0000
Message-ID: <180736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180736
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Very often, when opening Visual Studio Code (Codium in my case), or when opening a new folder, if you have with many extensions, the message in the title may appear.
I have no idea what exactly causes this to happen. With the many extensions I use, this message appears more than half of the time.

I managed to make the message spawn with only two extensions, but it isn't consistent at all (I managed to do it twice):

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install vscode with the extensions below (it can also be installed with `nix-shell`);
2. Open `code` (`codium` in my case). Maybe also load a folder;
3. You may see the notification: "Extensions have been modified on disk. Please reload the window.".

### Expected behavior
The notification shouldn't appear.

### Additional context
Here are the logs.
The notification message is in the logs, so it can be searched, then look the context around.

With many extensions: <redacted>
```
<redacted>
```
With few extensions: <redacted>
```
<redacted>
```
### Notify maintainers
@Synthetica9 @turion @bobby285271

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.9-zen1, NixOS, 22.11 (Raccoon), 22.11pre390234.2770cc0b1e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180736
