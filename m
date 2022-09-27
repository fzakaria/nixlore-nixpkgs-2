From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3 -> 4.1.1
Date: Tue, 27 Sep 2022 18:52:04 +0000
Message-ID: <192148.c1259918642@nixpkgs.nixlore.dev>
In-Reply-To: <192148@nixpkgs.nixlore.dev>
References: <192148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192148#issuecomment-1259918642
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! It looks like it doesn't build unfortunately, can you look into it?

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/03bf49vbs5h5kx01aibzyk194l8k98cb-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
tarring jdk
tar: Removing leading `/' from member names
tar: Removing leading `/' from hard link targets
tar: Write checkpoint 10000
tar: Write checkpoint 20000
tar: Write checkpoint 30000
tarring ffmpeg
tar: Removing leading `/' from member names
tar: Removing leading `/' from hard link targets
Buildfile: /build/source/build/build.xml

BUILD FAILED
/build/source/build/build.xml:41: Unsupported Java version: 1.8.0_281. To build, make sure that Java 17 is installed, and that JAVA_HOME points at the JDK that you want to use. For instance, on macOS, set it with:
export JAVA_HOME="`/usr/libexec/java_home -v 17`"

Total time: 0 seconds
