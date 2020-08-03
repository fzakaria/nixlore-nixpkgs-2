From: "guillaumecherel" <guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run the result of writeScriptBin when using fish shell.
Date: Mon, 03 Aug 2020 08:45:27 +0000
Message-ID: <94577.c667894187@nixpkgs.nixlore.dev>
In-Reply-To: <94577@nixpkgs.nixlore.dev>
References: <94577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94577#issuecomment-667894187
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, `builtins.readFile` was exactly what I was missing. Thanks!
