From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Wed, 05 Apr 2023 22:46:04 +0000
Message-ID: <222254.c1498249692@nixpkgs.nixlore.dev>
In-Reply-To: <222254@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#issuecomment-1498249692
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I actually decided to try and test it, but it seems trying to use the dbus backend fails with `ModuleNotFoundError: No module named 'gi'` and trying to use the filesystem backend expects `gnome-shell` and `gsettings` in PATH

Perhaps this needs `pygobject3` in `propagatedBuildInputs`? That seems to take care of most of that
