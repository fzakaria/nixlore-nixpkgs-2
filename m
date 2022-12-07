From: "adam-gaia" <adam-gaia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing: device ID has trailing '\n' when read with builtins.readFile
Date: Wed, 07 Dec 2022 14:38:39 +0000
Message-ID: <204891.c1341062681@nixpkgs.nixlore.dev>
In-Reply-To: <204891@nixpkgs.nixlore.dev>
References: <204891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204891#issuecomment-1341062681
X-GitHub-Login: adam-gaia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My workaround for now is using `id = (lib.strings.removeSuffix "\n" (builtins.readFile ./id));`
