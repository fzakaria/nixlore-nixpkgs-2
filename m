From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strange completion location breaks oh-my-zsh plugin
Date: Wed, 17 Nov 2021 16:05:24 +0000
Message-ID: <146393.c971724795@nixpkgs.nixlore.dev>
In-Reply-To: <146393@nixpkgs.nixlore.dev>
References: <146393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146393#issuecomment-971724795
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that plugin should not be needed as zsh automatically loads completions from `/run/current-system/sw/share/zsh/site-functions/` (where `$out/share/zsh/site-functions/_gcloud` gets linked to)
