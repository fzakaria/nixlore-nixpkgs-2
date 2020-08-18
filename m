From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aisleriot: 3.22.9 -> 3.22.11
Date: Tue, 18 Aug 2020 09:07:14 +0000
Message-ID: <95671.c675359106@nixpkgs.nixlore.dev>
In-Reply-To: <95671@nixpkgs.nixlore.dev>
References: <95671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95671#issuecomment-675359106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the change is intentional according to https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=907061:

> I don't know all the details here, but I believe that Guile uses the ELF format,  for its byte-compiled files, and they *are* ELF files, but they're not "normal" executables.  They contain Guile VM byte code, data sections, etc.
