From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Add option for using object storage as primary storage
Date: Sat, 02 Oct 2021 03:52:23 +0000
Message-ID: <139604.c932675917@nixpkgs.nixlore.dev>
In-Reply-To: <139604@nixpkgs.nixlore.dev>
References: <139604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139604#issuecomment-932675917
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since you mentioned "non-Amazon" implementations, can we use such an implementation in a VM test? :)

Oooo I'm unsure if there is a self-hosted S3-compatible object storage type out there? I'm personally using digital ocean's implementation at the moment. I'd imagine that it *would* be possible to do this with the Openstack Swift class object storage once options are added for it, though I've no idea of what's involved in setting it up.

Edit: Also, thanks for the review!
