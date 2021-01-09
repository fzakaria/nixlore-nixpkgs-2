From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 3.3.4 -> 3.3.6
Date: Sat, 09 Jan 2021 16:21:40 +0000
Message-ID: <108861.c757329866@nixpkgs.nixlore.dev>
In-Reply-To: <108861@nixpkgs.nixlore.dev>
References: <108861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108861#issuecomment-757329866
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rubas did you actually test this? It doesn't compile on Big Sur. This package needs to be updated to utilise `darwin-stubs`, otherwise the private frameworks it relies on aren't present, which it needs to build

You can try builds of the package with: `nix-build -A yabai`
