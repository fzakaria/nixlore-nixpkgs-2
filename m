From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup tries to update itself and fails with error: Read-only file system
Date: Sat, 20 Jun 2020 21:39:59 +0000
Message-ID: <91191.c647048369@nixpkgs.nixlore.dev>
In-Reply-To: <91191@nixpkgs.nixlore.dev>
References: <91191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91191#issuecomment-647048369
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say rustup should be patched to default to `--no-self-update` internally.
