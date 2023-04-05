From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Wed, 05 Apr 2023 22:52:31 +0000
Message-ID: <222254.c1498253838@nixpkgs.nixlore.dev>
In-Reply-To: <222254@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#issuecomment-1498253838
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is GI-based, you will need to add `gobject-introspection` and `wrapGAppsNoGuiHook` to `nativeBuildInputs`. Maybe you ran it from a Python-based Terminal emulator if it did not complain about missing `gi`? You can try to run it with empty `GI_TYPELIB_PATH` environment variable to detect missing GI typelib dependencies.
