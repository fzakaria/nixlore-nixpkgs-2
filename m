From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update darwin sdk hashes
Date: Sun, 12 Feb 2023 20:31:19 +0000
Message-ID: <210449.c1427125811@nixpkgs.nixlore.dev>
In-Reply-To: <210449@nixpkgs.nixlore.dev>
References: <210449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210449#issuecomment-1427125811
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Apple changed the locations of some headers, which breaks IOKit; see https://github.com/NixOS/nixpkgs/pull/215401#issuecomment-1427049425.

Please test things like this in the future, when possible (especially if OfBorg can't). If compute power is stopping you, see https://github.com/winterqt/darwin-build-box.
