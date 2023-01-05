From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix mongodb to a stable version
Date: Thu, 05 Jan 2023 20:35:44 +0000
Message-ID: <209175.r1238013815@nixpkgs.nixlore.dev>
In-Reply-To: <209175@nixpkgs.nixlore.dev>
References: <209175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209175#pullrequestreview-1238013815
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the error in CI, it seems you need to migrate all usages of `literalExpression` to `literalMD`.
