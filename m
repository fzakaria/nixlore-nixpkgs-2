From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use toShellVars for paperless-manage
Date: Sun, 09 Jul 2023 15:29:27 +0000
Message-ID: <242275.c1627748453@nixpkgs.nixlore.dev>
In-Reply-To: <242275@nixpkgs.nixlore.dev>
References: <242275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242275#issuecomment-1627748453
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The doc from the other PR is only necessary because it still doesn't quote shell vars correctly. toShellVars does.

The hint about using toJSON would be a handy addition though.
