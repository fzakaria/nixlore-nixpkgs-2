From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: set zig to zig_0_10
Date: Sun, 05 Feb 2023 02:58:51 +0000
Message-ID: <214630.c1416908578@nixpkgs.nixlore.dev>
In-Reply-To: <214630@nixpkgs.nixlore.dev>
References: <214630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214630#issuecomment-1416908578
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> zig 1.10 is marked broken on darwin, so this changes nothing.
> 
> [db76c9e](https://github.com/NixOS/nixpkgs/commit/db76c9e04a75599c094d6ffccfcbf40c17004207)

For me, this is the most correct way to mark ncdu as broken on darwin. Currently, this is not the case, and it causes build failures on the user's side, see #214545.
