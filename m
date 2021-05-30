From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luajit: fix stack corruption with pcall
Date: Sun, 30 May 2021 16:29:39 +0000
Message-ID: <124959.c851026138@nixpkgs.nixlore.dev>
In-Reply-To: <124959@nixpkgs.nixlore.dev>
References: <124959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124959#issuecomment-851026138
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also bigger than neovim, as it affects any protected call to LuaJSON's decode (we don't use this) which is used by other projects.
