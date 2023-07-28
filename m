From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFirefoxAddon sends deprecated hashes to fetchurl
Date: Fri, 28 Jul 2023 20:23:37 +0000
Message-ID: <245949.c1656288296@nixpkgs.nixlore.dev>
In-Reply-To: <245949@nixpkgs.nixlore.dev>
References: <245949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245949#issuecomment-1656288296
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try https://github.com/NixOS/nixpkgs/pull/245951, I tested with your repro cmd changing to `import ./.` in nixpkgs src with the patch.
