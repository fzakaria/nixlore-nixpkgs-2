From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Mon, 10 Jan 2022 05:44:30 +0000
Message-ID: <154154.c1008559406@nixpkgs.nixlore.dev>
In-Reply-To: <154154@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#issuecomment-1008559406
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

an alternative solution is to add an analog of `escapeShellArgs` for systemd exec directives (#154113). we don't care much which one ends up being chosen, as long as there's a way for people to avoid making the same mistake over and over again. :)
