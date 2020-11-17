From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 11:23:20 +0000
Message-ID: <104038.c728864089@nixpkgs.nixlore.dev>
In-Reply-To: <104038@nixpkgs.nixlore.dev>
References: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038#issuecomment-728864089
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe there's also a way to prevent the need of stripping at all:

> external means that debug symbols will be generated during the build, and after the compilation, they will be moved into a separate .debuginfo file.

https://github.com/openjdk/jdk11u/blob/master/doc/building.md#native-debug-symbols
