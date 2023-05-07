From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow arbitrary parameters in upstream servers
Date: Sun, 07 May 2023 09:30:32 +0000
Message-ID: <224688.c1537369418@nixpkgs.nixlore.dev>
In-Reply-To: <224688@nixpkgs.nixlore.dev>
References: <224688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224688#issuecomment-1537369418
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've re-added `backup` and made a documentation pass.

Without a separate `backup` variant `servers = { "backup.example.com" = { backup = true; }; };` works. Does it make sense to keep it?
