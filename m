From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dbus-cpp: init at 5.0.3
Date: Wed, 18 Oct 2023 21:51:49 +0000
Message-ID: <260941.c1769390185@nixpkgs.nixlore.dev>
In-Reply-To: <260941@nixpkgs.nixlore.dev>
References: <260941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260941#issuecomment-1769390185
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-tested by packaging more packages that depend on this, and eventually noticed that it was missing a fix:

```
CMake Error in src/qml/MediaScanner.0.1/CMakeLists.txt:
  Imported target "PkgConfig::DBUSCPP" includes non-existent path

    "/nix/store/jz9cc5mrw7vw9mrqmyp4xs1rhn0q4p4v-dbus-cpp-5.0.3/include"
```

Should be good-er now.
