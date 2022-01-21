From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: fix port option
Date: Fri, 21 Jan 2022 21:55:56 +0000
Message-ID: <156004.c1018893017@nixpkgs.nixlore.dev>
In-Reply-To: <156004@nixpkgs.nixlore.dev>
References: <156004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156004#issuecomment-1018893017
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `defaultText`s need `literalExpression` otherwise they will be rendered as strings. See line 60 for example.
