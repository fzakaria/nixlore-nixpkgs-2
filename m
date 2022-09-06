From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: disable static linking for Go packages
Date: Tue, 06 Sep 2022 19:08:02 +0000
Message-ID: <190034.c1238547768@nixpkgs.nixlore.dev>
In-Reply-To: <190034@nixpkgs.nixlore.dev>
References: <190034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190034#issuecomment-1238547768
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested that these are still built statically when using pkgsStatic?

Well, I'm not exactly familiar with `pkgsStatic`, and if it utilizes `stdenv`, it probably won't work because for Go static/dynamic linking is defined by `-ldflags`. Could you please link to some documentation or show how can I test this out?
