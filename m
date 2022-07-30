From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server "MSBUILD : error MSB1001: Unknown switch."
Date: Sat, 30 Jul 2022 15:46:37 +0000
Message-ID: <183978.c1200236322@nixpkgs.nixlore.dev>
In-Reply-To: <183978@nixpkgs.nixlore.dev>
References: <183978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183978#issuecomment-1200236322
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, looks like the `--no-self-contained` abd `--self-contained` flags are available only for .NET 6 and newer. My bad, I'll look into fixing it.
