From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation doesn't support dot directories as src/srcs/sources
Date: Tue, 07 Feb 2023 14:02:14 +0000
Message-ID: <208615.c1420824575@nixpkgs.nixlore.dev>
In-Reply-To: <208615@nixpkgs.nixlore.dev>
References: <208615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208615#issuecomment-1420824575
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be a bit late, but afaik, stdenv.mkDerivation expects by default an archive as the source. If ```src``` is a folder, you should add ```dontUnpack = true;``` or overwrite the unpackPhase.
