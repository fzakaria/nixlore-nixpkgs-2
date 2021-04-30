From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated neovim config breaks plugins (shouldn't enable filetype detection nor syntax highlighting)
Date: Fri, 30 Apr 2021 15:46:38 +0000
Message-ID: <118953.c830186631@nixpkgs.nixlore.dev>
In-Reply-To: <118953@nixpkgs.nixlore.dev>
References: <118953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118953#issuecomment-830186631
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you use use configure.packages (not configure.vam or configure.pathogen) this should be fixed. I haven't fixed it for the other package managers which should be removed anyway IMO.
