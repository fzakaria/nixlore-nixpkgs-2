From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: some applications from kde or gnome don't work when installed
Date: Thu, 26 Nov 2020 17:27:20 +0000
Message-ID: <105052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105052
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I wanted to install some applications of the Kontact suite: Korganizer and Kmail.
However, after installation, the applications did not work as expected, for example, Kmail did not start and Korganizer had no way of installing calendars.
I know that this is maybe to avoid installing many dependencies, but it should not, in my opinion, be this restrictive as it makes these applications unusable.
Other applications have this problem in the Gnome ecosystem like Evolution.
On ArchLinux, when installing Korganizer and then launching it, it works perfectly out of the box even when KDE isn't installed on the system.
To give options to the users, maybe providing them with a *Full (korganizerFull, kmailFull...) variation would be a good idea.

**To Reproduce**
Steps to reproduce the behavior for Kmail and Evolution:
1. install Kmail or Evolution on a clean system (with or without Plasma)
2. try launching it
3. it crashes

Steps to reproduce the behavior for Korganizer:
1. Install Korganizer on a clean system (with or without Plasma)
2. launch it
3. It stays stuck
4. exit and install Akonadi
5. launch it, it should not get stuck anymore
6. try adding a calendar (right click on the down left part of the application -> Add Calendar)
7. Only available option is Knot

**Expected behavior**
The applications or a *Full version of them should work out of the box after their installation.
This means that they should not crash at startup and that their main functionalities should be present.

**Screenshots**
Cannot add calendars to Korganizer (after installing Akonadi):
![image](https://user-images.githubusercontent.com/31109099/100377224-2055c000-3011-11eb-8985-4a6f18eeb664.png)
Kmail crashing after installation:
![image](https://user-images.githubusercontent.com/31109099/100377303-4b401400-3011-11eb-8024-fb9dbb7e4ae8.png)
Evolution crashing after install:
![image](https://user-images.githubusercontent.com/31109099/100377358-6743b580-3011-11eb-8523-d6b853bcc6cc.png)

**Additional context**
I have Plasma installed and active on my system.

**Notify maintainers**

KDE maintainers: @ttuegel @vandenoever @nyanloutre
Gnome maintainers: @hedning @jtojnar @worldofpeace @dasj19

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.75, NixOS, 21.03.20201110.dd1b7e3 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(narice): `"nixpkgs-21.03pre253014.6625284c397"`
 - channels(root): `"nixos-21.03pre251971.a371c107116"`
 - nixpkgs: `/home/narice/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: kdeApplications.korganizer, kdeApplications.kmail, gnome3.evolution...
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105052
