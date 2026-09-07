From: "efficacy38" <efficacy38@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Mon, 07 Sep 2026 09:07:32 +0000
Message-ID: <163024.c5568205016@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-5568205016
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@no-mood I think we are almost done. There are some features that I might add in the future.

Currently, we have the following two methods to trigger Kopia snapshot, but we currently only implement the first feature below:
1. nixos module (as client) -> other kopia repository (s3, sftp...)
2. other kopia client -> nixos module(as a kopia repository) -> other kopia repository

I think the current MR is quite big and the first feature is met most of usecases, so I don't want to add more code to this module at this moment to add the second feature (it needs to considering reverse proxy, certificate, kopia config setting...).

So if you want to help with this module, would you help us test this module and review the current Nix code? :>
