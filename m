From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minecraft LWJGL Failed to load a library
Date: Thu, 01 Dec 2022 02:01:09 +0000
Message-ID: <203850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203850
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/34f41a0848dfd66e2d60baba2f16f73f1a00d34d/pkgs/games/minecraft/default.nix

```
17:54:39.247
Minecraft client 1.19.2 is ready to start.
17:54:39.247
Starting!
17:54:39.247
Using default game log configuration client-1.12.xml (outputs XML)
17:54:41.062
Building optimized datafixer
17:54:42.171
[STDERR]: [LWJGL] Failed to load a library. Possible solutions:
	a) Add the directory that contains the shared library to -Djava.library.path or -Dorg.lwjgl.librarypath.
	b) Add the JAR that contains the shared library to the classpath.
17:54:42.172
[STDERR]: [LWJGL] Enable debug mode with -Dorg.lwjgl.util.Debug=true for better diagnostics.
17:54:42.172
[STDERR]: [LWJGL] Enable the SharedLibraryLoader debug mode with -Dorg.lwjgl.util.DebugLoader=true for better diagnostics.
17:54:42.706
[STDERR]: java.lang.NoClassDefFoundError: Could not initialize class com.mojang.blaze3d.systems.RenderSystem
17:54:42.707
[STDERR]: 	at ac.a(SourceFile:66)
17:54:42.707
[STDERR]: 	at efu.a(SourceFile:2359)
17:54:42.708
[STDERR]: 	at efu.a(SourceFile:2354)
17:54:42.708
[STDERR]: 	at net.minecraft.client.main.Main.a(SourceFile:214)
17:54:42.708
[STDERR]: 	at net.minecraft.client.main.Main.main(SourceFile:51)
17:54:42.770

17:54:42.770
Process crashed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203850
