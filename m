From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gradle`'s toolchain support does not work with IntelliJ IDEA
Date: Thu, 22 Dec 2022 14:26:22 +0000
Message-ID: <207153.c1362902415@nixpkgs.nixlore.dev>
In-Reply-To: <207153@nixpkgs.nixlore.dev>
References: <207153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207153#issuecomment-1362902415
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the report. I like your workaround. Do you have the energy (time and power/motivation) to implement the change and file a PR?

Sure, I can give it a shot :) Shouldn't be too hard since I already have a working shell.nix

> In case you start working on this, please check which other options could be converted to properties and put into `$out/lib/gradle/gradle.properties`. I would have to think about it, so take it with a grain of salt, but I suspect `org.gradle.java.home` could be used instead of setting `JAVA_HOME` for the wrapper and `org.gradle.jvmargs` instead of `--add-flags`
> 
> https://github.com/NixOS/nixpkgs/blob/a7428fc296233233e94ac3e87faa485f6061e19f/pkgs/development/tools/build-managers/gradle/default.nix#L74

Sure!
