From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elasticsearch: update configuration
Date: Tue, 07 Sep 2021 01:49:44 +0000
Message-ID: <136900.c913932375@nixpkgs.nixlore.dev>
In-Reply-To: <136900@nixpkgs.nixlore.dev>
References: <136900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136900#issuecomment-913932375
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, ES is trying to do port scanning. This is problematic for many server providers, I received an unfriendly message from hetzner asking me many questions. Since this is pretty bad, I'm going to go ahead and merge this.
