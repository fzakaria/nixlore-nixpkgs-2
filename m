From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Intellij overhaul
Date: Thu, 26 Oct 2023 13:31:22 +0000
Message-ID: <259373.c1781133125@nixpkgs.nixlore.dev>
In-Reply-To: <259373@nixpkgs.nixlore.dev>
References: <259373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259373#issuecomment-1781133125
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review`:

```
23 packages built:
jetbrains.clion jetbrains.datagrip jetbrains.dataspell jetbrains.gateway jetbrains.goland jetbrains.idea-community jetbrains.idea-community-bin jetbrains.idea-ultimate jetbrains.jcef jetbrains.jcef.unpacked jetbrains.jdk jetbrains.jdk-no-jcef jetbrains.jdk-no-jcef.debug jetbrains.jdk.debug jetbrains.mps jetbrains.phpstorm jetbrains.pycharm-community jetbrains.pycharm-community-bin jetbrains.pycharm-professional jetbrains.rider jetbrains.ruby-mine jetbrains.rust-rover jetbrains.webstorm
```

I tested Intellij Community, Intellij Ultimate and PyCharm Community: all seem to work.

---- 

Out of curiosity, what is the benefit of having a `ides.json` file? As I understand it, this is mostly static information, so why can't this be a `nix` file? If this is just a nixpkgs convention I am unaware of, my apologies in advance
