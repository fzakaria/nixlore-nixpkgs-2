From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trash-cli || TypeError: '<' not supported between instances of 'NoneType' and 'datetime.datetime'
Date: Fri, 27 Jan 2023 04:26:31 +0000
Message-ID: <212817.c1406004508@nixpkgs.nixlore.dev>
In-Reply-To: <212817@nixpkgs.nixlore.dev>
References: <212817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212817#issuecomment-1406004508
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting the issue. I didn't know that it wasn't a problem with the nix package, sorry.

Running `trash-restore --sort none` works so it seems that you are right in your bug report that `trash-cli` can't handle some files in my trash bin.
