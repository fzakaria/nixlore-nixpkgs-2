From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reperf: add printbox-text to propagatedBuildInputs
Date: Fri, 13 May 2022 13:47:09 +0000
Message-ID: <172864.c1126075593@nixpkgs.nixlore.dev>
In-Reply-To: <172864@nixpkgs.nixlore.dev>
References: <172864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172864#issuecomment-1126075593
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do users of the `reperf` package use the `reperf` library or the `reperf.lib` one? If `reperf.lib` is seldom used, then propagating `printbox-text` might not be a good idea.
