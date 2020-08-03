From: "guillaumecherel" <guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run the result of writeScriptBin when using fish shell.
Date: Mon, 03 Aug 2020 07:13:41 +0000
Message-ID: <94577.c667849986@nixpkgs.nixlore.dev>
In-Reply-To: <94577@nixpkgs.nixlore.dev>
References: <94577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94577#issuecomment-667849986
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround (or maybe a solution) using `writeShellScriptBin` works as it adds the shebang automatically at the head of the file. In the end, I'm not sure if this issue should be considered a bug of `writeScriptBin` or not and if this behaviour should be documented somewhere.
