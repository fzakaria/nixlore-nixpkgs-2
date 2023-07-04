From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Tue, 04 Jul 2023 11:22:46 +0000
Message-ID: <241458.c1620064398@nixpkgs.nixlore.dev>
In-Reply-To: <241458@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#issuecomment-1620064398
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> poetry: 1.4.2 -> 1.5.1

All commit messages lack changelogs, as required by CONTRIBUTING.md.

> poetry-core: 1.5.1 -> 1.6.1

That's too big a change for master. This is a blocker currently, hence marking it as a draft. You could use an override for the time being.

> poetry-plugin-export: 1.3.1 -> 1.4.0
> python310Packages.poetry-plugin-export: 1.3.1 -> 1.4.0
> python311Packages.poetry-plugin-export: 1.3.1 -> 1.4.0

Every changed attribute should roughly receive its own commit. So one commit per plugin for example.
