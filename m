From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross compiling extensions
Date: Sun, 04 Dec 2022 09:22:12 +0000
Message-ID: <202041.c1336358062@nixpkgs.nixlore.dev>
In-Reply-To: <202041@nixpkgs.nixlore.dev>
References: <202041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202041#issuecomment-1336358062
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not possible to cross-compile neovim without using emulatedSystems because its buildsystem is trying to use the nvim binary for generating documentation.
