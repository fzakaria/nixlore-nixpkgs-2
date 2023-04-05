From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Wed, 05 Apr 2023 23:31:20 +0000
Message-ID: <222254.c1498281903@nixpkgs.nixlore.dev>
In-Reply-To: <222254@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#issuecomment-1498281903
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push adds gobject-introspection as a nativeBuildInput. 

> > it is probably best if `glib` is in `GI_TYPELIB_PATH` added by the wrapper just to be sure.
> 
> It isn't clear from this comment what you think I need to edit to make this work. Can you clarify this bit?

Oh, I get it now, this is just saying I need to add wrapGAppsNoGuiHook. Let me add that too just in case.
