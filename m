From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ois: 1.5 -> 1.5.1
Date: Sun, 15 Aug 2021 21:59:32 +0000
Message-ID: <134213.c899115294@nixpkgs.nixlore.dev>
In-Reply-To: <134213@nixpkgs.nixlore.dev>
References: <134213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134213#issuecomment-899115294
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes `ogre_1_9`'s build to fail with:

```
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
OIS_INCLUDE_DIR (ADVANCED)
   used as include directory in directory /build/source/Samples
   ...
```
