From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passExtensions.pass-import not working due to breaking change in pykeepass
Date: Thu, 19 Nov 2020 13:38:46 +0000
Message-ID: <104088.c730380257@nixpkgs.nixlore.dev>
In-Reply-To: <104088@nixpkgs.nixlore.dev>
References: <104088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104088#issuecomment-730380257
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to add pykeypass to https://github.com/NixOS/nixpkgs/blob/ba093e25d466ffdbe43b1967eb2057649887b55e/pkgs/tools/security/pass/extensions/import.nix#L4
