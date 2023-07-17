From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud.generate.sh: update script
Date: Mon, 17 Jul 2023 22:04:39 +0000
Message-ID: <244057.c1638949136@nixpkgs.nixlore.dev>
In-Reply-To: <244057@nixpkgs.nixlore.dev>
References: <244057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244057#issuecomment-1638949136
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually this can't be run anywhere because nc4nix just dumps its file in the current directory :s but it's an improvement. I also dont like that we call `rm`: what's the point of logs if we remove them ? instead we should run the script into a TMPDIR or gitignore the logs.
