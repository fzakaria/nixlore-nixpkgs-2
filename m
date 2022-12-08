From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing: device ID has trailing '\n' when read with builtins.readFile
Date: Thu, 08 Dec 2022 16:00:40 +0000
Message-ID: <204891.c1342945826@nixpkgs.nixlore.dev>
In-Reply-To: <204891@nixpkgs.nixlore.dev>
References: <204891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204891#issuecomment-1342945826
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adam-gaia: Are you sure the file `id` doesn't have a trailing newline? (Check with `hexdump -C ./id`.)

The only way to fix this would be for the nixos syncthing module to always remove trailing newlines. Do we want that?
