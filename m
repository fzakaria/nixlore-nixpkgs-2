From: "moinessim" <moinessim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build darwin packages depending on SkyLight private framework on Big Sur
Date: Fri, 21 May 2021 20:33:13 +0000
Message-ID: <105964.c846239871@nixpkgs.nixlore.dev>
In-Reply-To: <105964@nixpkgs.nixlore.dev>
References: <105964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105964#issuecomment-846239871
X-GitHub-Login: moinessim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @cmacrae , I tried to install yabai with nixpkgs in macos Big Sur and ran into this same issue.
Did you manage to install it?

Tried generating the stubs for SkyLight, with https://github.com/NixOS/darwin-stubs
, but it says "Framework 'SkyLight' does not have a library to stub"
I believe the framework exists in my machine, since these folders are present:
```
/System/Library/PrivateFrameworks/SkyLight.framework/
├── Resources -> Versions/Current/Resources
└── Versions
    ├── A
    │   ├── Resources
    │   │   ├── AquaAppearanceHelper.app
    │   │   │   └── Contents
    │   │   │       ├── Info.plist
    │   │   │       ├── MacOS
    │   │   │       │   └── AquaAppearanceHelper
    │   │   │       ├── PkgInfo
    │   │   │       ├── Resources
    │   │   │       ├── _CodeSignature
    │   │   │       │   └── CodeResources
    │   │   │       └── version.plist
    │   │   ├── Configuration.plist
    │   │   ├── CursorAsset
    │   │   ├── CursorAsset_base
    │   │   ├── Info.plist
    │   │   ├── SkyLightShaders.air64.metallib
    │   │   ├── WSInfo
    │   │   ├── WindowServer
    │   │   └── version.plist
    │   └── _CodeSignature
    │       └── CodeResources
    └── Current -> A
```

Thanks!
