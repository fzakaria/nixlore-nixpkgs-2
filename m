From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: append RT_DIR arg in wrapper
Date: Mon, 01 May 2023 15:25:46 +0000
Message-ID: <229298.c1529834435@nixpkgs.nixlore.dev>
In-Reply-To: <229298@nixpkgs.nixlore.dev>
References: <229298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229298#issuecomment-1529834435
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks ok. Another approach might be to add it to the generated config in `result/etc/luarocks/config-5.2.lua` . I am not sure but that way I think someone might be able to override it.
