From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problematic behavior of `buildGoModule` in conjunction with `vendorSha256`
Date: Thu, 04 Jun 2020 10:44:25 +0000
Message-ID: <89310.c638771519@nixpkgs.nixlore.dev>
In-Reply-To: <89310@nixpkgs.nixlore.dev>
References: <89310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89310#issuecomment-638771519
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo also made some progress on getting vgo2nix to work nicely with `buildGoModule`: https://github.com/nlewo/nixpkgs/commit/09ac010e4fe4fb5cfa89a452912cc759dba20427#diff-5cc2ec5eab07fa4ee4e3ba57846f5134R53 This means we no longer have evil fixed-input derivations.
