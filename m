From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Wed, 18 Oct 2023 16:22:01 +0000
Message-ID: <258558.r1685451141@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#pullrequestreview-1685451141
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is some great work. The nixos test in particular. 

It seems the package doesn't build on darwin, please view the ofborg logs. Either fix the build, remove darwin from platforms, or mark it as broken on darwin.

I'm not the best when it comes to systemd hardening options, so i hold of on that for now, but i wouldn't dismiss the comments by schuelermine without a response. I've commonly seen other modules tag the redundant options with a comment stating where it is also implied.

Can the `args` be rephrased in accordance with RFC42 as a `settings` attr where `name = true` adds a `--name`? I'm not sure if there is a precedent for this. If not, i'd appreciate a `extraArgs` option.
