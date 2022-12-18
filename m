From: "meierw" <meierw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-language-nodejs: 3.47.0 -> 3.49.0
Date: Sun, 18 Dec 2022 09:57:23 +0000
Message-ID: <206685.c1356761596@nixpkgs.nixlore.dev>
In-Reply-To: <206685@nixpkgs.nixlore.dev>
References: <206685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206685#issuecomment-1356761596
X-GitHub-Login: meierw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also DRYed up the vendorHash, since is the same for pulumi languages (both python and nodejs in this case). There possibly is a neater way of doing it, but I'm not aware of it, since I'm still fairly new to Nix language.
