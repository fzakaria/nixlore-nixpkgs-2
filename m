From: "AlexKnauth" <AlexKnauth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gambit and Gerbil Scheme: fixes for aarch64-darwin, Leveldb: 1.20 -> 1.23
Date: Wed, 22 Dec 2021 22:44:28 +0000
Message-ID: <151780.c999924046@nixpkgs.nixlore.dev>
In-Reply-To: <151780@nixpkgs.nixlore.dev>
References: <151780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151780#issuecomment-999924046
X-GitHub-Login: AlexKnauth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With that patch, `irrlicht` and `minetestserver_5` are successfully compiling, but `minetest`, `minetestclient_4`, and `minetestserver_4` are not.

The next couple errors on those look like this:
```
-- Configuring done
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
GETTEXT_LIBRARY
    linked by target "minetestserver" in directory /tmp/nix-build-minetest-0.4.17.1.drv-0/source/src

-- Generating done
...
CMake Generate step failed.  Build files cannot be regenerated correctly.
```
