From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luarocks-admin miss shell completions
Date: Mon, 24 Jul 2023 15:13:03 +0000
Message-ID: <244833.c1648102819@nixpkgs.nixlore.dev>
In-Reply-To: <244833@nixpkgs.nixlore.dev>
References: <244833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244833#issuecomment-1648102819
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in pkgs/development/tools/misc/luarocks/default.nix, the call to generate completion should be moved to before the wrapping. 
And it should be called for luarocks-admin too thanks for noticing. Let me know if you wanna do it.
