From: "kirinnee" <kirinnee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-ef
Date: Mon, 23 May 2022 11:57:54 +0000
Message-ID: <161332.c1134580371@nixpkgs.nixlore.dev>
In-Reply-To: <161332@nixpkgs.nixlore.dev>
References: <161332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161332#issuecomment-1134580371
X-GitHub-Login: kirinnee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it necessary to package it in Nix? [Installing it as dotnet tool](https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-tool-install) works fine.

True, but dotnet tooling path needs to be added and multiple .NET version is a little messy. Lastly, CI becomes complicated when using nix-shell to execute CI
