From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/os-specific: stdenv.lib -> lib
Date: Sat, 16 Jan 2021 17:38:58 +0000
Message-ID: <109490.c761603482@nixpkgs.nixlore.dev>
In-Reply-To: <109490@nixpkgs.nixlore.dev>
References: <109490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109490#issuecomment-761603482
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah that makes sense, and it's unfortunate.

If saw `rebuilds: 0`, then it makes it easier to merge as there's almost no risk in breaking something.... and the linting gate can just be bypassed.
