From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup tries to update itself and fails with error: Read-only file system
Date: Mon, 22 Jun 2020 17:44:49 +0000
Message-ID: <91191.c647677853@nixpkgs.nixlore.dev>
In-Reply-To: <91191@nixpkgs.nixlore.dev>
References: <91191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91191#issuecomment-647677853
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the problem here is, we build rustup with `--features no-self-update` (I also tried `--features=no-self-update` with `=` instead of space).
Still, I get the same error.
