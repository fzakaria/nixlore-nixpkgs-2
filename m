From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire crashes - Command "modules" does not exist
Date: Tue, 09 Mar 2021 11:31:46 +0000
Message-ID: <115492.c793753161@nixpkgs.nixlore.dev>
In-Reply-To: <115492@nixpkgs.nixlore.dev>
References: <115492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115492#issuecomment-793753161
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks a bit similar to the error described [here](https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-781674629), which was solved by cleaning up a stale symlink in `~/.config/systemd/user`.
