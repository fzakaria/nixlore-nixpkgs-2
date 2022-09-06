From: "abeforgit" <abeforgit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains JDK does not support JCEF
Date: Tue, 06 Sep 2022 12:09:16 +0000
Message-ID: <160468.c1238060365@nixpkgs.nixlore.dev>
In-Reply-To: <160468@nixpkgs.nixlore.dev>
References: <160468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160468#issuecomment-1238060365
X-GitHub-Login: abeforgit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to chime in and say I've also managed to get the setup @pschyska described working (the patched binary)
Works like a charm with the (as of now) latest 17.0.4  binaries
I just had to add `pango` and `cairo` to the dependencies in the `makeLibraryPath` argument
Thank you!
