From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nginx: update nginxMainline and nginxModules
Date: Mon, 17 Aug 2020 08:04:45 +0000
Message-ID: <95573.c674728641@nixpkgs.nixlore.dev>
In-Reply-To: <95573@nixpkgs.nixlore.dev>
References: <95573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95573#issuecomment-674728641
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Attribute `meta.broken = true;` does not work. How to mark non-working modules?

you can add an `assert` in the module itself however given that nginx modules are passed at build time rather than being independent derivations there is no `meta` or `meta.broken`.
