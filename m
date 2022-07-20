From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akonadi: Add package argument for PostgreSQL support
Date: Wed, 20 Jul 2022 19:12:42 +0000
Message-ID: <182195.c1190654871@nixpkgs.nixlore.dev>
In-Reply-To: <182195@nixpkgs.nixlore.dev>
References: <182195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182195#issuecomment-1190654871
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this seems to work correctly now and feels better than the config file that I copied from the Gentoo ebuild. Interestingly, akonadictl seems to always start the version of the server that comes with the current system configuration as opposed to the one from its own package, which threw me off a bit. Sounds like a separate issue.
