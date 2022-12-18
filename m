From: "iujakchu" <iujakchu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware segmentation fault
Date: Sun, 18 Dec 2022 09:31:14 +0000
Message-ID: <175570.c1356755496@nixpkgs.nixlore.dev>
In-Reply-To: <175570@nixpkgs.nixlore.dev>
References: <175570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175570#issuecomment-1356755496
X-GitHub-Login: iujakchu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply add `programs.YOUR-SHELL.enable = true;`to your configuration.nix solves this.
