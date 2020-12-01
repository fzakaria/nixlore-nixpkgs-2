From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r2mod_cli: init at 1.0.5
Date: Tue, 01 Dec 2020 19:58:56 +0000
Message-ID: <105391.c736783862@nixpkgs.nixlore.dev>
In-Reply-To: <105391@nixpkgs.nixlore.dev>
References: <105391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105391#issuecomment-736783862
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening because it's running the [makefile](https://github.com/Foldex/r2mod_cli/blob/master/Makefile) from the source directory (which only contains an install step) in the build phase. What's wrong with just overwriting phases?
