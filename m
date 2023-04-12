From: "aplund" <aplund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-drivers: Brother HL-L3230CDW driver version 1.0.2-0
Date: Wed, 12 Apr 2023 21:55:52 +0000
Message-ID: <222837.c1506011490@nixpkgs.nixlore.dev>
In-Reply-To: <222837@nixpkgs.nixlore.dev>
References: <222837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222837#issuecomment-1506011490
X-GitHub-Login: aplund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The brother scripts and binaries use the location of the files in /opt/brother to figure out parameters like the name of the printer.  It isn't really possible to move them around.  I've tried to take approaches in other brother drivers to compensate for this as much as possible.  I'm still a little confused as to what's going on with the linker as the fixup doesn't seem to change the interpreter parameter in the ELFs.
