From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Signal Desktop faulty version potentially causing data loss
Date: Mon, 17 May 2021 14:13:57 +0000
Message-ID: <108772.c842359918@nixpkgs.nixlore.dev>
In-Reply-To: <108772@nixpkgs.nixlore.dev>
References: <108772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108772#issuecomment-842359918
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up: I've just merged #122926 to hopefully resolve this once and for all and the Python wrapper script should take care of the database re-encryption when launching Signal-Desktop as usual but the user experience isn't that great and you probably want to backup `~/.config/Signal/` first in case the script fails unexpectedly.
