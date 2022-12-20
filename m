From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mountable folders from GNOME online accounts disappear and must be disabled and enabled to appear again
Date: Tue, 20 Dec 2022 06:50:04 +0000
Message-ID: <206970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206970
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have two google accounts in my gnome "online accounts" dialog in the GNOME settings configured.
The "Files" setting is activated for them.

Typically, the "Files" application then shows me the folders in its sidebar like this:

![Screenshot from 2022-12-20 07-40-05-](https://user-images.githubusercontent.com/29044/208600857-419b636b-89a9-4576-9465-01743e704cdf.png)

When i suspend&wakeup my laptop or reboot it, the remote folders disappear from the sidebar:

![Screenshot from 2022-12-20 07-39-34](https://user-images.githubusercontent.com/29044/208600929-30a9e8a7-1948-46ab-ae10-054d22ade4e8.png)

In order to fix it, i need to *disable* one account in the "online accounts" dialog, which then *freezes*. After restarting the GNOME settings app and entering "online accounts" again, i can enable the account again.
After doing this with only one of both google accounts, *both* of them appear in the file application's sidebar again.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure at least one Google account, i guess, and activate "files" access
2. Check that the "Files" app shows the folder in the left sidebar
3. reboot the laptop
4. Observe that the item disappeared from the sidebar.
5. Disable & enable the "files" access from this account. The GNOME Settings app will freeze while doing that.
6. "Files" app sidebar icon is back again.

### Expected behavior

The files access to this account in the "Files" app should never disappear.
The GNOME Settings "Online Accounts" dialog should never freeze when unchecking settings of a google account

### Screenshots

-already embedded in the text-

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-21.11.tar.gz, nixos-21.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206970
