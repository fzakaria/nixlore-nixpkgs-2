From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reportlab: Move Pillow into propagatedBuildInputs
Date: Wed, 22 Mar 2023 14:22:39 +0000
Message-ID: <216761.c1479655476@nixpkgs.nixlore.dev>
In-Reply-To: <216761@nixpkgs.nixlore.dev>
References: <216761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216761#issuecomment-1479655476
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checks now pass (great!), but wouldn't it be better to squash the two commits into a single one?

Also, I think the commit message "Add trailing newline to default.nix" is misleading, because the complaint from the bot was not because of newlines, but because of whitespace from indentation on an empty line. Just your initial commit without the indentation on the empty line would be enough.
