From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] *: sha256 = sha256-.. => hash = sha256-..
Date: Mon, 08 Feb 2021 19:10:34 +0000
Message-ID: <112388.c775375724@nixpkgs.nixlore.dev>
In-Reply-To: <112388@nixpkgs.nixlore.dev>
References: <112388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112388#issuecomment-775375724
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `fetchpatch` and `fetchgit` (therefore also `fetchFromGitHub` with submodules) do not support hash yet: https://github.com/NixOS/nixpkgs/pull/79987
