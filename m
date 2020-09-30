From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3 -m venv` creates virtualenv with read-only files that cannot be replaced
Date: Wed, 30 Sep 2020 10:41:49 +0000
Message-ID: <99156.c701310850@nixpkgs.nixlore.dev>
In-Reply-To: <99156@nixpkgs.nixlore.dev>
References: <99156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99156#issuecomment-701310850
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: at first I misinterpreted the issue and thought it's about symlinks to `/nix/store` which are expected to be created and to be read-only, but `python -m venv --copies venv` suffers too
