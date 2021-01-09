From: "rubas" <rubas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 3.3.4 -> 3.3.6
Date: Sat, 09 Jan 2021 16:46:56 +0000
Message-ID: <108861.c757333410@nixpkgs.nixlore.dev>
In-Reply-To: <108861@nixpkgs.nixlore.dev>
References: <108861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108861#issuecomment-757333410
X-GitHub-Login: rubas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmacrae 
Thank you! You re correct. It's no building.  I had it installed earlier via brew without any issues. 

First time I hear about `darwin-stubs` ... sadly I'm of no help. 

Is @koekeishiya already aware of this?

~~~
clang src/manifest.m src/osax/sa_loader.c src/osax/sa_payload.c src/osax/sa_mach_bootstrap.c -std=c99 -Wall -g -O0 -fvisibility=hidden -mmacosx-version-min=10.13 -F/System/Library/PrivateFrameworks -framework Carbon -framework Cocoa -framework CoreServices -framework SkyLight -framework ScriptingBridge -o bin/yabai
ld: framework not found SkyLight
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [makefile:59: bin/yabai] Error 1
~~~
