From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PACKAGE REQUEST] Sharenix
Date: Sat, 02 Oct 2021 16:58:19 +0000
Message-ID: <139894.c932784038@nixpkgs.nixlore.dev>
In-Reply-To: <139894@nixpkgs.nixlore.dev>
References: <139894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139894#issuecomment-932784038
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not much, this just fetches the src (through fetchurl which isnt preferred when fetchFromGitHub is possible) and look for a makefile, which does not exist for this project. Please read the nixpkgs manual.
