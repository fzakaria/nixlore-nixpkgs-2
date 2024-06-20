From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable `config.strictDepsByDefault = true` by default
Date: Thu, 20 Jun 2024 00:23:41 +0000
Message-ID: <178468.c2179605523@nixpkgs.nixlore.dev>
In-Reply-To: <178468@nixpkgs.nixlore.dev>
References: <178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178468#issuecomment-2179605523
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that cmake effectively puts buildInputs in the search path and before PATH when strictDeps is true and should probably get fixed before strictDeps becomes the default. one attempt to fix this is here https://github.com/NixOS/nixpkgs/pull/318226 but it is still a WIP.
