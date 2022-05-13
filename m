From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dump_syms: init at unstable-2022-05-05; buildMozillaMach: create buildsymbols
Date: Fri, 13 May 2022 04:11:54 +0000
Message-ID: <172710.c1125638355@nixpkgs.nixlore.dev>
In-Reply-To: <172710@nixpkgs.nixlore.dev>
References: <172710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172710#issuecomment-1125638355
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is using the most recent commit of dump_syms instead of the v0.0.7 tag reasonable? v0.0.7 uses symbolic 8.0, but it seems the issue that ESR is stuck on has already been fixed in newer versions of symbolic. Ref: https://github.com/getsentry/symbolic/pull/326
