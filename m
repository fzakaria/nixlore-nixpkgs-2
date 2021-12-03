From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build gcc9.4 due to signal 11 (Segmentation fault)
Date: Fri, 03 Dec 2021 09:02:53 +0000
Message-ID: <148391.c985333664@nixpkgs.nixlore.dev>
In-Reply-To: <148391@nixpkgs.nixlore.dev>
References: <148391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148391#issuecomment-985333664
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, OK.  I don't know being a segfault doesn't give much information by itself.  Probably a bug in gcc or some of the build tools.  Or something else, e.g. a zen CPU bug also used to cause segfaults in gcc build for me IIRC.
