From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use originalSrc for nixpkgs-update bot
Date: Fri, 16 Sep 2022 09:48:18 +0000
Message-ID: <191354.r1110427198@nixpkgs.nixlore.dev>
In-Reply-To: <191354@nixpkgs.nixlore.dev>
References: <191354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191354#pullrequestreview-1110427198
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the better solution here would be to just have a default `passthru.updateScript` that knows how to handle the `outputHash` from the resholve derivations.
