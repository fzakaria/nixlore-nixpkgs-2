From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] buildGoModule: deprecate vendorSha256 attribute
Date: Mon, 09 Oct 2023 14:10:06 +0000
Message-ID: <258204.c1753089263@nixpkgs.nixlore.dev>
In-Reply-To: <258204@nixpkgs.nixlore.dev>
References: <258204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258204#issuecomment-1753089263
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would opt for removing references to `vendorSha256` in `go.section.md`, and adding the deprecation notice to the release note (`nixos/doc/manual/release-notes/rl-2311.section.md`).
