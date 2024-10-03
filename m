From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Thu, 03 Oct 2024 20:41:28 +0000
Message-ID: <200864.c2392294882@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-2392294882
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So because what ever reason i had now to recompile the package again on my system, so my zfs machine was again failing here. I actually forgot that i wanted to test it with a recreated `/tmp` on a `utfonly=off` and `normalization=none` dataset.
So i gave it a shot and can confirm that this directly fixes the failing test for me. 
Just in case someone still is interested on that topic :slightly_smiling_face:
