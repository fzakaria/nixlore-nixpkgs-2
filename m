From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pipewire: Use formats.json, stricter typing and break up extremely long lines.
Date: Thu, 01 Apr 2021 13:06:51 +0000
Message-ID: <118154.c811894754@nixpkgs.nixlore.dev>
In-Reply-To: <118154@nixpkgs.nixlore.dev>
References: <118154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118154#issuecomment-811894754
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm using what the module generates, but `json.generate` (https://github.com/NixOS/nixpkgs/blob/master/pkgs/pkgs-lib/formats.nix#L40-L46) runs the output of `builtins.toJSON` through `jq` to prettify it.
