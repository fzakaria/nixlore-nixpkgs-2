From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Wed, 11 Nov 2020 15:56:45 +0000
Message-ID: <103461.c725504081@nixpkgs.nixlore.dev>
In-Reply-To: <103461@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#issuecomment-725504081
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuelgrf ah right, we only added support for system fmt 3 days ago: https://github.com/PCSX2/pcsx2/pull/3838, before that we ended up using a baked in one. This derivation should still work with the baked in fmt though: `No system fmt was found. Using bundled`

The build failed before that because I forgot to add myself to maintainers-list.nix
