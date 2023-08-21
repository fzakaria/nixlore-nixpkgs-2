From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb-bin: 23.1.7 -> 23.1.8
Date: Mon, 21 Aug 2023 06:27:05 +0000
Message-ID: <250442.c1685725342@nixpkgs.nixlore.dev>
In-Reply-To: <250442@nixpkgs.nixlore.dev>
References: <250442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250442#issuecomment-1685725342
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update part looks good to me. However the this will not work on darwin because `buildFHSEnv` is not supported on darwin IIRC.
