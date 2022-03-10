From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate-utils pulls inkscape to the system
Date: Thu, 10 Mar 2022 19:45:16 +0000
Message-ID: <163590.c1064428789@nixpkgs.nixlore.dev>
In-Reply-To: <163590@nixpkgs.nixlore.dev>
References: <163590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163590#issuecomment-1064428789
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact `inkscape` appears in the binary wrappers, in the definition of `XDG_DATA_DIRS`. Not being a runtime dependence, it should not.

I suppose this should be fixed in `wrapGAppsHook`.
