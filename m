From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix run ...` error: unfree license, but no option to allow unfree
Date: Fri, 15 Jan 2021 03:50:32 +0000
Message-ID: <109421.c760627483@nixpkgs.nixlore.dev>
In-Reply-To: <109421@nixpkgs.nixlore.dev>
References: <109421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109421#issuecomment-760627483
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that since you’re running `nix run` as root, you’ll need to put that in root’s home directory (`/root/.config/nixpkgs/config.nix`), not your own home directory.
