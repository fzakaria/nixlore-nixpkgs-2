From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: undefine functions that don't work on Nix
Date: Mon, 13 Jul 2020 08:24:18 +0000
Message-ID: <92950.c657403519@nixpkgs.nixlore.dev>
In-Reply-To: <92950@nixpkgs.nixlore.dev>
References: <92950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92950#issuecomment-657403519
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of appending the commands to $template, this updated commit appends them to oh-my-zsh.sh, because:
1. This way it would also affect users who didn't copy the template file to their home directory.
2. Users who have copied it to their home directory previously won't need to update the file.
