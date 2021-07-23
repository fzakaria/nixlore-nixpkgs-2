From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: make `poolSettings` properly overridable
Date: Fri, 23 Jul 2021 16:20:57 +0000
Message-ID: <131248.c885751598@nixpkgs.nixlore.dev>
In-Reply-To: <131248@nixpkgs.nixlore.dev>
References: <131248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131248#issuecomment-885751598
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it provides a nice default so users don't have to muck around if they just want to get a service up and running. If the service is for personal use the values don't really matter that much. If the service for a "real" or "production" setting there is no way we can provide reasonable defaults because the values will entirely depend on a dozen factors we don't know - simply tweaking one value won't provide much value. So I think the current module covers both scenarios nicely, and as a bonus keeps things simple for me users or users who want a simple self hosted instance.

My 2 cents at least.
