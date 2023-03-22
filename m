From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove
Date: Wed, 22 Mar 2023 16:32:21 +0000
Message-ID: <222236.c1479897892@nixpkgs.nixlore.dev>
In-Reply-To: <222236@nixpkgs.nixlore.dev>
References: <222236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222236#issuecomment-1479897892
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @K900 , that makes sense now!
On topic of this PR: the new option is confusing at best. `hidpi.enable = true` made sense as something to enable on >200 DPI screens. It seems like the settings are reversed for `fonts.optimizeForVeryHighDPI.enable = true`, as in setting this on a >200DPI screen breaks things as reported by other users in #194594
