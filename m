From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Wed, 12 Jul 2023 16:24:32 +0000
Message-ID: <242084.c1632848819@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-1632848819
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, paperless is still using sqlite by default for backwards compatibility with old paperless deployments.

Interesting. Maybe that warrants a warning or a stateVersion condition? 

Also makes it even more interesting to ensure the exporter works. ;)
