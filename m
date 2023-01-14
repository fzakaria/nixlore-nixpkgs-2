From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sat, 14 Jan 2023 19:58:44 +0000
Message-ID: <208964.c1382903009@nixpkgs.nixlore.dev>
In-Reply-To: <208964@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#issuecomment-1382903009
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it passed again but still nothing built. `buildNpmPackage` should do `npm run build` by default but it doesn't here? Why does it do that when I do `nix-build . -A kaufkauflist` though?
