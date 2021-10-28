From: "pinn3" <pinn3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.intelephense: init at 1.7.1
Date: Thu, 28 Oct 2021 15:36:04 +0000
Message-ID: <143281.c953964054@nixpkgs.nixlore.dev>
In-Reply-To: <143281@nixpkgs.nixlore.dev>
References: <143281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143281#issuecomment-953964054
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that `intelephense` uses a non-standard license, and that `node2nix` just extracts it from its `package.json`. Is this acceptable or should it be overwritten with `lib.licenses.unfree`?
