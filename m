From: "John-Rodriguez-Git" <John-Rodriguez-Git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium icon
Date: Sun, 11 Jul 2021 17:56:11 +0000
Message-ID: <129955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129955
X-GitHub-Login: John-Rodriguez-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
No Icon is shown for VsCodium in Cinnamon. In KDE Plasma there is only the correct Icon in the Task bar.

**To Reproduce**
Steps to reproduce the behavior:
In my bash history I have both:
1. nix-env -iA nixos.vscodium-fhs
2. sudo nix-env -iA nixos.vscodium-fhs
3. ...

**Expected behavior**
I expect that the Icon, that is shown in the KDE Panel, is shown everywhere, at the appropiate places, instead of a placeholder or nothing. The icon shown in the Plasma Panel is the correct one that is also used here: https://github.com/VSCodium 

**Screenshots**
KDE Plasma:
![Screenshot_20210711_190519](https://user-images.githubusercontent.com/87267596/125204106-c8a45600-e27b-11eb-957a-acdcc35b629e.png)

In the Open with dialog:
![Screenshot_20210711_191301](https://user-images.githubusercontent.com/87267596/125204152-15882c80-e27c-11eb-9801-5b4415b254cc.png)
![Screenshot_20210711_191400](https://user-images.githubusercontent.com/87267596/125204171-305aa100-e27c-11eb-8290-86491b7e6675.png)
Hmm, it appears multiple times in this dialog.

Cinnamon:
![2021-07-11_20-21](https://user-images.githubusercontent.com/87267596/125206115-c515cc80-e285-11eb-8101-b83920ef374a.png)


**Additional context**
Here is the Icon for the .desktop file defined: https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/applications/editors/vscode/generic.nix#L33

**Notify maintainers**
@Synthetica9 
@turion 
Thanks for packaging vscodium!

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.1408.9376bf7b342 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05.1408.9376bf7b342"`
 - channels(linux): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: vscodium-fhs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129955
