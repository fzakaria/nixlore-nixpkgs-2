From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 16:59:00 +0000
Message-ID: <104038.c729062805@nixpkgs.nixlore.dev>
In-Reply-To: <104038@nixpkgs.nixlore.dev>
References: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038#issuecomment-729062805
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a little bit strange how `--with-native-debug-symbols=none` behave. I'd expect that `libjvm.so` should be quite smaller which is not the case.

I also tried `--with-native-debug-symbols=extarnal` decrease size by around 200MB. But I'm unsure if `-debug` package contains the same stuff as with `--with-native-debug-symbols=internal`
