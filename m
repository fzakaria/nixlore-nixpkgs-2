From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/update.nix does not work with some packages
Date: Tue, 09 Feb 2021 21:23:37 +0000
Message-ID: <112583.c776253358@nixpkgs.nixlore.dev>
In-Reply-To: <112583@nixpkgs.nixlore.dev>
References: <112583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112583#issuecomment-776253358
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha. That's probably it then. unstableGitUpdater works with no inputs in the common case (when the src has a url attr)
