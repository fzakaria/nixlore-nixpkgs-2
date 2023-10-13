From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at v1.0.1
Date: Fri, 13 Oct 2023 14:54:40 +0000
Message-ID: <256516.r1676667448@nixpkgs.nixlore.dev>
In-Reply-To: <256516@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516#pullrequestreview-1676667448
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/by-name` looks for `package.nix` rather than `default.nix` so if you rename `pkgs/by-name/ha/harlequin/default.nix` to `pkgs/by-name/ha/harlequin/package.nix` the changes to`all-packages.nix` are no longer needed.
