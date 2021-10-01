From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools refactor: don't use huge `with pkgs;`
Date: Fri, 01 Oct 2021 12:11:48 +0000
Message-ID: <140070.c932174931@nixpkgs.nixlore.dev>
In-Reply-To: <140070@nixpkgs.nixlore.dev>
References: <140070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140070#issuecomment-932174931
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why can't we also put `makeModulesClosure` and `makeInitrd` into `let inherit`?
