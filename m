From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin sandbox breaks Go 1.18 vendor download
Date: Tue, 23 Aug 2022 03:39:10 +0000
Message-ID: <182889.c1223492962@nixpkgs.nixlore.dev>
In-Reply-To: <182889@nixpkgs.nixlore.dev>
References: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889#issuecomment-1223492962
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you running Nix in single-user mode or multi-user mode? If the latter, you'll need to replace your copy of the Nix daemon.
