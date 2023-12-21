From: "joranvar" <joranvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evil-WinRM OpenSSL: initialization error
Date: Thu, 21 Dec 2023 07:40:59 +0000
Message-ID: <255276.c1865783684@nixpkgs.nixlore.dev>
In-Reply-To: <255276@nixpkgs.nixlore.dev>
References: <255276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255276#issuecomment-1865783684
X-GitHub-Login: joranvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that openssl has moved md4 to legacy.  I can enable md4 from the command line (`nix run nixpkgs#openssl -- -provider legacy md4`), but I have not yet found a way to enable it in the openssl.cnf or settings being used inside the evil-winrm derivation.
