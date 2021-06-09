From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code override for package broken on MacOS
Date: Wed, 09 Jun 2021 07:07:52 +0000
Message-ID: <126272.c857444982@nixpkgs.nixlore.dev>
In-Reply-To: <126272@nixpkgs.nixlore.dev>
References: <126272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126272#issuecomment-857444982
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~But what is the purpose of replacing `code` with a variable when `code` is not in fact variable? The archive appears to always just include a file called `code`.~~

I checked VSCodium https://github.com/VSCodium/vscodium/releases and the folder does contain `codium`.

I haven't researched this too thoroughly but so far it looks like:

VSCode -> `code`
VSCode Insiders -> `code`
VSCodium -> `codium`
VSCodium Insiders doesn't exist https://github.com/VSCodium/vscodium/issues/148
