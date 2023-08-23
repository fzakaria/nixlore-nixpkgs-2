From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: 0.20.2 -> 0.21.0
Date: Wed, 23 Aug 2023 11:52:09 +0000
Message-ID: <250956.c1689823431@nixpkgs.nixlore.dev>
In-Reply-To: <250956@nixpkgs.nixlore.dev>
References: <250956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250956#issuecomment-1689823431
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
│       last 10 log lines:                                                                                                                                    │
│       >   Build step for fmt failed: 1                                                                                                                      │
│       > Call Stack (most recent call first):                                                                                                                │
│       >   /nix/store/p4yxdhbwfijv7yfakvs6xxsmxwgqxy7g-cmake-3.26.4/share/cmake-3.26/Modules/FetchContent.cmake:1762:EVAL:2 (__FetchContent_directPopulate)  │
│       >   /nix/store/p4yxdhbwfijv7yfakvs6xxsmxwgqxy7g-cmake-3.26.4/share/cmake-3.26/Modules/FetchContent.cmake:1762 (cmake_language)                        │
│       >   /nix/store/p4yxdhbwfijv7yfakvs6xxsmxwgqxy7g-cmake-3.26.4/share/cmake-3.26/Modules/FetchContent.cmake:1976 (FetchContent_Populate)                 │
│       >   cMake/FreeCAD_Helpers/SetupLibFmt.cmake:40 (FetchContent_MakeAvailable)                                                                           │
│       >   CMakeLists.txt:52 (SetupLibFmt)                                                                                                                   │
│       >                                                                                                                                                     │
│       >                                                                                                                                                     │
│       > -- Configuring incomplete, errors occurred!     
```
