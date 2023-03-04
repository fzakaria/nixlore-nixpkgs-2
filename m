From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 04 Mar 2023 23:56:35 +0000
Message-ID: <216245.c1454927447@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1454927447
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have removed the `config.nix` file and related recursions in the module because Howdy already has fallbacks builtin, so missing keys in the config file do not affect it. This simplifies the module a lot.
