From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: support for darwin
Date: Thu, 29 Jun 2023 02:31:24 +0000
Message-ID: <240092.c1612350649@nixpkgs.nixlore.dev>
In-Reply-To: <240092@nixpkgs.nixlore.dev>
References: <240092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240092#issuecomment-1612350649
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben upon further inspection, CPC has a custom fork of liblua specifically for improved compatibility with the game itself. I don't think that replacing the custom patched Lua for a prebuilt one would work very well with the emulator.

(~~Maybe the custom Lua should get split out into its own package, `liblua-craftos` or similar?~~)

Also, if you rebase onto master, there should be some working tests that ensure this PR's changes work properly on all platforms.
