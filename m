From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # interpreter does not know about replaced/stripped pacakges of minimal python called pkgs.python38
Date: Sat, 09 Jan 2021 19:00:15 +0000
Message-ID: <108840.c757351815@nixpkgs.nixlore.dev>
In-Reply-To: <108840@nixpkgs.nixlore.dev>
References: <108840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108840#issuecomment-757351815
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this issue it's about  the fact that python does not recognize modules missing like tkinter (which are part/builtin of the original `Python3.8` interpreter) and assumes that they are installed
- in  #108842 it's about the package naming/calling semantic where nixos/nixpkgs brakes with the standard (without a reason?) - so current `pkgs.python38` is a minimal version and should be names accordingly  e.g. `python38-slim`
