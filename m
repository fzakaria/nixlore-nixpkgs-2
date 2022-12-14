From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: give the choice to wrap startup commands (to set packpath, rtp, providers etc) or add them to initrc
Date: Wed, 14 Dec 2022 11:28:21 +0000
Message-ID: <205932.c1351055457@nixpkgs.nixlore.dev>
In-Reply-To: <205932@nixpkgs.nixlore.dev>
References: <205932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205932#issuecomment-1351055457
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. the legacyWrapper does need to use a string and it would be a pain for everyone to deprecate that until we get a proper new wrapper. So the PR doesnt deprecate the usage anymore.
