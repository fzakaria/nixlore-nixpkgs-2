From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: allow empty archive base name
Date: Wed, 12 Jan 2022 15:12:26 +0000
Message-ID: <154061.r850615920@nixpkgs.nixlore.dev>
In-Reply-To: <154061@nixpkgs.nixlore.dev>
References: <154061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154061#pullrequestreview-850615920
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`archiveBaseName` is used as a default for the non-nullable `prune.prefix`. pruning might break entirely with empty archive name prefixes
