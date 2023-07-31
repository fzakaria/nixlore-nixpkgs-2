From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woodpecker-*: 0.15.11 -> 1.0.0
Date: Mon, 31 Jul 2023 14:34:42 +0000
Message-ID: <246186.c1658492921@nixpkgs.nixlore.dev>
In-Reply-To: <246186@nixpkgs.nixlore.dev>
References: <246186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246186#issuecomment-1658492921
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we configure the module to add this to the service path by default?

I think it's best not to bloat the closure of a service if it is not needed. As a middle-ground, I think we might be able to add a `path` option to the `services.woodpecker-agents.agents.<name>` attribute set (and make use of it in the example configuration).

EDIT: this can be done in a parallel PR, let's keep this one focused on updating the package.
