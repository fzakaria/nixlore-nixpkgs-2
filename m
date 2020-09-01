From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell extensions: gsettings does not find the schema.
Date: Tue, 01 Sep 2020 20:17:37 +0000
Message-ID: <92265.c685108046@nixpkgs.nixlore.dev>
In-Reply-To: <92265@nixpkgs.nixlore.dev>
References: <92265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92265#issuecomment-685108046
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a different issue with the same underlying cause. Eventually, I want to patch gnome-control-center as described in https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-407058615 but until that is done we will need to partially revert https://github.com/NixOS/nixpkgs/commit/f63d94eba340c05cd241c478deb518204514fce8. **Edit:** opened https://github.com/NixOS/nixpkgs/pull/96925
