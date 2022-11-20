From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Osquery Package
Date: Sun, 20 Nov 2022 15:45:42 +0000
Message-ID: <193673.c1321164746@nixpkgs.nixlore.dev>
In-Reply-To: <193673@nixpkgs.nixlore.dev>
References: <193673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193673#issuecomment-1321164746
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think I have it all working at least for x86_64 linux, I did have to sacrifice the system controls table to compile against glibc 2.34 but I don't think that's the worst for now. I am not sure I have will have the time soon to put together the changes to read directly from `/proc/sys` rather than using the removed `sysctl.h` library.
