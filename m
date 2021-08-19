From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use luajit-openresty with Neovim on aarch64-darwin
Date: Thu, 19 Aug 2021 13:34:13 +0000
Message-ID: <134791.c901920415@nixpkgs.nixlore.dev>
In-Reply-To: <134791@nixpkgs.nixlore.dev>
References: <134791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134791#issuecomment-901920415
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I suppose, if it works.  I would probably go further and switched the default `luajit` for aarch64-darwin instead of keeping the neovim condition, because this luarocks failure is blocking almost all of `luajitPackages` (even if luajit itself might perhaps work fine).

EDIT: `luajitPackages.luxio.aarch64-darwin` is the only success so far.
