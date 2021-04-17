From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix docs cross compilation (again)
Date: Sat, 17 Apr 2021 13:16:44 +0000
Message-ID: <119705.c821821214@nixpkgs.nixlore.dev>
In-Reply-To: <119705@nixpkgs.nixlore.dev>
References: <119705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119705#issuecomment-821821214
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>This will not build. I tried it before. You need to put buildPackages.gtk-doc into buildInputs when cross-compiling to trick it into thinking it has a gtk-doc, otherwise it will fail.<del>
