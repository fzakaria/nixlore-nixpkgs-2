From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Tue, 12 Sep 2023 23:37:00 +0000
Message-ID: <252348.c1716686747@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1716686747
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is actually breaking before the init is even executed in the initialization of the kernel. Maybe when loading the bcachefs kernel module?

That could be it, but I'm unsure as to why some tests work and others don't. Was there any new nix-specific patches to the base kernel in nixpkgs?
