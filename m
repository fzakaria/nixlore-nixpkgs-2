From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix typos in xa and dxa
Date: Wed, 17 Mar 2021 20:43:38 +0000
Message-ID: <116662.r614766994@nixpkgs.nixlore.dev>
In-Reply-To: <116662@nixpkgs.nixlore.dev>
References: <116662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116662#pullrequestreview-614766994
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

substituteInPlace expects the filename as first argument: https://github.com/NixOS/nixpkgs/blob/1beb0613fd7e9724f6ad431f9c3e4ec5b528d7b9/pkgs/stdenv/generic/setup.sh#L737
