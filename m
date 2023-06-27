From: "MilkyWayboi" <MilkyWayboi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 27 Jun 2023 09:32:24 +0000
Message-ID: <179323.c1609135426@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1609135426
X-GitHub-Login: MilkyWayboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alr so i turned on logs for Java Edition

and Here are The Results:

Vanilla: ```12:02:08.002
[STDERR]: 	at enn.a(SourceFile:2424)
12:02:08.002
[STDERR]: 	at enn.a(SourceFile:2419)
12:02:08.002
[STDERR]: 	at net.minecraft.client.main.Main.main(SourceFile:220)
12:02:08.002
[STDERR]: Caused by: java.lang.ExceptionInInitializerError: Exception java.lang.UnsatisfiedLinkError: Failed to locate library: liblwjgl.so [in thread "Render thread"]
12:02:08.003
[STDERR]: 	at org.lwjgl.system.Library.loadSystem(Library.java:164)
12:02:08.003
[STDERR]: 	at org.lwjgl.system.Library.loadSystem(Library.java:63)
12:02:08.003
[STDERR]: 	at org.lwjgl.system.Library.<clinit>(Library.java:51)
12:02:08.003
[STDERR]: 	at org.lwjgl.system.MemoryUtil.<clinit>(MemoryUtil.java:100)
12:02:08.003
[STDERR]: 	at ehh.<clinit>(SourceFile:8)
12:02:08.003
[STDERR]: 	at eie.<init>(SourceFile:48)
12:02:08.003
[STDERR]: 	at eil.<init>(SourceFile:19)
12:02:08.003
[STDERR]: 	at eil.<init>(SourceFile:23)
12:02:08.003
[STDERR]: 	at eil.<clinit>(SourceFile:11)
12:02:08.003
[STDERR]: 	at com.mojang.blaze3d.systems.RenderSystem.<clinit>(SourceFile:50)
12:02:08.003
[STDERR]: 	at net.minecraft.client.main.Main.main(SourceFile:208)
12:02:08.063

12:02:08.063
Process crashed with exit code 1```
Fabric: ```12:31:02.409
Preparing to launch minecraft client for fabric-loader-0.14.21-1.20.1
12:31:05.204
Checking installations.
12:31:05.208
Minecraft client fabric-loader-0.14.21-1.20.1 is ready to start.
12:31:05.208
Starting!
12:31:05.209
Using default game log configuration client-1.12.xml (outputs XML)
12:31:06.663
Class path entries reference missing files: /home/ion/.minecraft/libraries/io/netty/netty-transport-native-epoll/4.1.82.Final, linux-aarch_64/netty-transport-native-epoll-4.1.82.Final, linux-aarch_64.jar, /home/ion/.minecraft/libraries/io/netty/netty-transport-native-epoll/4.1.82.Final, linux-x86_64/netty-transport-native-epoll-4.1.82.Final, linux-x86_64.jar, natives-linux/lwjgl-glfw-3.3.1, natives-linux.jar, natives-linux/lwjgl-jemalloc-3.3.1, natives-linux.jar, natives-linux/lwjgl-openal-3.3.1, natives-linux.jar, natives-linux/lwjgl-opengl-3.3.1, natives-linux.jar, natives-linux/lwjgl-stb-3.3.1, natives-linux.jar, natives-linux/lwjgl-tinyfd-3.3.1, natives-linux.jar, natives-linux/lwjgl-3.3.1, natives-linux.jar - the game may not load properly!
12:31:06.665
Loading Minecraft 1.20.1 with Fabric Loader 0.14.21
12:31:06.808
Loading 3 mods:
	- fabricloader 0.14.21
	- java 19
	- minecraft 1.20.1
12:31:06.839
SpongePowered MIXIN Subsystem Version=0.8.5 Source=file:/home/ion/.minecraft/libraries/net/fabricmc/sponge-mixin/0.12.5+mixin.0.8.5/sponge-mixin-0.12.5+mixin.0.8.5.jar Service=Knot/Fabric Env=CLIENT
12:31:10.501
188 Datafixer optimizations took 109 milliseconds```
not sure if this helps but i thought it was a good idea yo put this in
