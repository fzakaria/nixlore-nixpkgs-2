From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: regenerate with node2nix 1.9.0
Date: Sat, 23 Jan 2021 12:51:52 +0000
Message-ID: <110545.c765983248@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-765983248
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention that the last four lines of ldgallery/viewer/generate.sh contain an ugly fix for the util-linux rename. Those lines probably need to be removed now that the issue is fixed in node2nix itself.
