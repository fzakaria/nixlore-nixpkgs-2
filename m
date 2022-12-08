From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing: device ID has trailing '\n' when read with builtins.readFile
Date: Thu, 08 Dec 2022 16:28:46 +0000
Message-ID: <204891.c1342982541@nixpkgs.nixlore.dev>
In-Reply-To: <204891@nixpkgs.nixlore.dev>
References: <204891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204891#issuecomment-1342982541
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `0a` at the end is newline (https://www.asciitable.com/).
