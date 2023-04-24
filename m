From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Mon, 24 Apr 2023 14:08:02 +0000
Message-ID: <223593.c1520230170@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1520230170
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It comes under bundled plugins. Run `ls $(dirname $(which clion | xargs readlink))/../clion/plugins`, if you see a directory beginning with a nix hash, thats the installed copilot plugin (assuming you only have one plugin installed with this method).
