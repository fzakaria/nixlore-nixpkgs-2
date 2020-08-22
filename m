From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.5 -> 6.7; fix cross compiling
Date: Sat, 22 Aug 2020 17:42:30 +0000
Message-ID: <95910.c678670210@nixpkgs.nixlore.dev>
In-Reply-To: <95910@nixpkgs.nixlore.dev>
References: <95910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95910#issuecomment-678670210
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-interactive build mode is needed when using it for bootstrapping (otherwise it causes dependency loops, similarly to bash and stdenv) and `doCheckByDefault` nixpkgs feature.

So do not remove it, please.
