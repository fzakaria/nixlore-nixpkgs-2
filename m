From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Mon, 21 Sep 2020 17:36:06 +0000
Message-ID: <97781.c696262914@nixpkgs.nixlore.dev>
In-Reply-To: <97781@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#issuecomment-696262914
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that both `package.json` and `yarn.lock` are read from the source by default:

https://github.com/NixOS/nixpkgs/blob/75ee18766ac52a97df1dc55a11a2d44cb0e68d0e/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix#L226-L227

Locally I have not had to add any of them as argument. Can you help me understand why I need to manually add them here? And do I need to add them both?

> do you mind squishing all the node commits into a single one

Will do :+1:
