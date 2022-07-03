From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Sun, 03 Jul 2022 19:40:55 +0000
Message-ID: <179323.c1173159792@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1173159792
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the same problem. I can aditionally provide some logs:
```
[21:37:57] [main/INFO]: Building optimized datafixer
[21:38:00] [Render thread/INFO]: [STDERR]: [LWJGL] Failed to load a library. Possible solutions:
	a) Add the directory that contains the shared library to -Djava.library.path or -Dorg.lwjgl.librarypath.
	b) Add the JAR that contains the shared library to the classpath.
[21:38:00] [Render thread/INFO]: [STDERR]: [LWJGL] Enable debug mode with -Dorg.lwjgl.util.Debug=true for better diagnostics.
[21:38:00] [Render thread/INFO]: [STDERR]: [LWJGL] Enable the SharedLibraryLoader debug mode with -Dorg.lwjgl.util.DebugLoader=true for better diagnostics.
[21:38:01] [Render thread/INFO]: [STDERR]: java.lang.NoClassDefFoundError: Could not initialize class com.mojang.blaze3d.systems.RenderSystem
[21:38:01] [Render thread/INFO]: [STDERR]: 	at ac.a(SourceFile:65)
[21:38:01] [Render thread/INFO]: [STDERR]: 	at eev.a(SourceFile:2306)
[21:38:01] [Render thread/INFO]: [STDERR]: 	at eev.a(SourceFile:2301)
[21:38:01] [Render thread/INFO]: [STDERR]: 	at net.minecraft.client.main.Main.main(SourceFile:207)
```
