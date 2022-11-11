From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: init at 1.2.1
Date: Fri, 11 Nov 2022 13:10:42 +0000
Message-ID: <200599.c1311680098@nixpkgs.nixlore.dev>
In-Reply-To: <200599@nixpkgs.nixlore.dev>
References: <200599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200599#issuecomment-1311680098
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The hedgedoc package](https://github.com/NixOS/nixpkgs/blob/d44a146cc1c6cf91547f4788610a1ded3c4e45d5/pkgs/servers/web-apps/hedgedoc/default.nix) also depends on `sqlite` and what they do is set up `buildPhase` to build the required native dependencies from source instead of fetching vendored ones. That could be a good start
