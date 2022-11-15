From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud won't install
Date: Tue, 15 Nov 2022 11:55:55 +0000
Message-ID: <195415.c1315205657@nixpkgs.nixlore.dev>
In-Reply-To: <195415@nixpkgs.nixlore.dev>
References: <195415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195415#issuecomment-1315205657
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing this as well. 
Would assume that this line is causing the `Command "upgrade" is not defined.` error:
https://github.com/NixOS/nixpkgs/blob/8c8f38c1367fa90ff87d28a44b82fd8e59dc088d/nixos/modules/services/web-apps/nextcloud.nix#L892

Not sure how to best debug this.
