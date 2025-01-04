From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Sat, 04 Jan 2025 17:38:11 +0000
Message-ID: <252310.c2571364476@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2571364476
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change, some builds using clang log `clang++: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]` per file compiled. I am not really sure why. Maybe the build already specifies `-pie` so our second `-pie` gets ignored?
