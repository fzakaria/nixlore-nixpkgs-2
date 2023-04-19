From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Wed, 19 Apr 2023 11:41:28 +0000
Message-ID: <225496.c1514584530@nixpkgs.nixlore.dev>
In-Reply-To: <225496@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496#issuecomment-1514584530
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had not thought about wireplumber, nice usecase ! also it could be used for generateLuarocksConfig which now produces a big string with ugly empty lines etc. 

lib/generators.nix looks fine, it's a pot-pourri of stuff. @ony I think you could try to refactor generateLuarocksConfig with your function to :
1. justify it
2. prove that it works
