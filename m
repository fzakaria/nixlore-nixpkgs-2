From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kresd: runtime fixes
Date: Sun, 16 Aug 2020 07:01:26 +0000
Message-ID: <95222.c674488972@nixpkgs.nixlore.dev>
In-Reply-To: <95222@nixpkgs.nixlore.dev>
References: <95222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95222#issuecomment-674488972
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and `lib/systemd/` does get applied?  (from `systemd.packages = [ package ];`)

EDIT: no, that implementation seems safe.  I'm looking into making `systemd.tmpfiles.packages` resilient to this.
