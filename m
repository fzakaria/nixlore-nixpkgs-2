From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitea: 1.19.4 -> 1.20.0
Date: Mon, 17 Jul 2023 16:47:46 +0000
Message-ID: <243883.c1638508076@nixpkgs.nixlore.dev>
In-Reply-To: <243883@nixpkgs.nixlore.dev>
References: <243883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243883#issuecomment-1638508076
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, @bendlas sorry, I'm not sure if I fully understand the problem you had in #241497. Is it possible to provide a minimal reproducer?

I think we already have that: If the instance comes up, we don't need the patch.

An earlier release candidate crashed for me on startup without it (because it tried to write to `app.ini`).
