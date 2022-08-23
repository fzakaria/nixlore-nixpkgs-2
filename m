From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchurl: disallow specifying both `sha256` and `hash`
Date: Tue, 23 Aug 2022 15:13:19 +0000
Message-ID: <182953.c1224216018@nixpkgs.nixlore.dev>
In-Reply-To: <182953@nixpkgs.nixlore.dev>
References: <182953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182953#issuecomment-1224216018
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, perhaps.  This seemed simple and foolproof.  I just wanted to get some OK solution so this PR can get merged without dropping packages.   EDIT: meaning that later improvements are welcome &ndash; and people will get the `throw` so it should just "get maintained by itself" in future.

I now checked eval against master and found no dropped packages anymore.
