From: "orivej-nixos" <orivej-nixos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.4.4 -> 1.4.5
Date: Sat, 23 May 2020 13:58:31 +0000
Message-ID: <88609.c633059099@nixpkgs.nixlore.dev>
In-Reply-To: <88609@nixpkgs.nixlore.dev>
References: <88609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88609#issuecomment-633059099
X-GitHub-Login: orivej-nixos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests have failed on Darwin due to an inconsistency in `stat` arguments. I have added a patch that should help.
