From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Conditionally enable ImageMagick PHP extension
Date: Sun, 18 Apr 2021 10:35:46 +0000
Message-ID: <115372.c821970375@nixpkgs.nixlore.dev>
In-Reply-To: <115372@nixpkgs.nixlore.dev>
References: <115372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115372#issuecomment-821970375
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, keeping it enabled by default is a good idea. Something like `mkEnableOption "some fancy description" // { default = true; }` is probably what's needed here
