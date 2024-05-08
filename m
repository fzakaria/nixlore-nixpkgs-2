From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: as login shell via module
Date: Wed, 08 May 2024 16:04:27 +0000
Message-ID: <258957.c2100915019@nixpkgs.nixlore.dev>
In-Reply-To: <258957@nixpkgs.nixlore.dev>
References: <258957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258957#issuecomment-2100915019
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what could work would be to launch bash/another POSIX shell and immediately `exec` into nu?
