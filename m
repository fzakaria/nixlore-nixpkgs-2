From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UE5 (Unreal Engine 5 Game Engine)
Date: Sun, 30 May 2021 14:19:23 +0000
Message-ID: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Now that we have access to Unreal Engine 5's source code, it would be nice to have a ue5 package which corresponds to the main branch of UE5 `ue5-main`. 

The [quick start](https://docs.unrealengine.com/4.26/en-US/SharingAndReleasing/Linux/BeginnerLinuxDeveloper/SettingUpAnUnrealWorkflow/) documentation shows some steps to getting it working, however as a NixOS newbie I got stuck when it begun requiring things of `dotnet` (I also wasn't making a package which was just making my life more difficult). 

Apparently the stages to get this setup are:
> 1. Clone the branch
> 2. Run `Setup.sh` in the root folder
> 3. Run `GenerateProjectFiles.sh` in the root folder
> 4. Run `make`

Some things to note:
* Their scripts use `/bin/bash` which need changing to be `/bin/sh` (or maybe there's a better way of doing this with Nix)
* There are internal programs for `mono` and `dotnet` (I think), however I couldn't get these working. Trying to use my own versions of these sort of worked but never fully got things working

Would love to see this! Thank you!

**Metadata**

* homepage URL:https://www.unrealengine.com/en-US/unreal-engine-5?sessionInvalidated=true
* source URL: https://github.com/EpicGames/UnrealEngine/tree/ue5-main
* license: Unreal® Engine End User License Agreement
* platforms: Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124963
