From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuaPackage: pass propagatedBuildInputs to final derivation
Date: Sun, 03 Jan 2021 13:11:13 +0000
Message-ID: <108311.c753614759@nixpkgs.nixlore.dev>
In-Reply-To: <108311@nixpkgs.nixlore.dev>
References: <108311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108311#issuecomment-753614759
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto thx for quick response! `GC64` should be stable, so far I didn't have any problems. If you can get trace please open separate issue, I'll take a look.

You can try latest luajit ( https://github.com/NixOS/nixpkgs/pull/108198 ) it has few bugfixes which are maybe related.
