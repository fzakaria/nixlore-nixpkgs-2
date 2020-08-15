From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use args ? attr for passthru (closes #94246)
Date: Sat, 15 Aug 2020 21:49:02 +0000
Message-ID: <94251.c674450487@nixpkgs.nixlore.dev>
In-Reply-To: <94251@nixpkgs.nixlore.dev>
References: <94251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94251#issuecomment-674450487
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will now pass on empty strings where the prior one would eat them (i.e., if you passed `postBuild = ""`, the prior version would eat it, now it will honor it and pass on `postBuild = ""`). It may be that a base OpenGL package, for example, does this.
