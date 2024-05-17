From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 107: faust-0.9.90: 1 advisory [5.5]
Date: Fri, 17 May 2024 00:48:44 +0000
Message-ID: <142965.c2116436920@nixpkgs.nixlore.dev>
In-Reply-To: <142965@nixpkgs.nixlore.dev>
References: <142965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142965#issuecomment-2116436920
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably best to add a `meta.knownVulnerabilities` entry with the CVE identifier, like this:

https://github.com/NixOS/nixpkgs/blob/402031bfe65dba24a9ea6ebb27a1b0bff94feb10/pkgs/applications/graphics/ImageMagick/6.x.nix#L123-L142
