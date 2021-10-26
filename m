From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MultiMC bin package
Date: Tue, 26 Oct 2021 14:37:15 +0000
Message-ID: <143022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143022
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
MultiMC is a crossplatform Minecraft launcher.

**Difference to already existing `multimc` package**
The currently provided `multimc` package does build MultiMC from source. This removes the availability to login with Microsoft accounts since the needed API keys and secrets are not part of the open source code.

To be able to login with a Microsoft account, one needs to use the official builds instead: https://multimc.org/#Download

**Potential problems**
MultiMC looks for installed Java versions. With the source code the path could be fixed to a JDK that has been set as the derivation's dependency. This isn't (probably?) possible anymore since the application has already been build.

I do not know how to work around this issue.

**Metadata**

* homepage URL: https://multimc.org/
* source URL: https://github.com/MultiMC/Launcher
* license: unfree
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143022
