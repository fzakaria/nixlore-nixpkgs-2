From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Tue, 19 Jan 2021 08:40:05 +0000
Message-ID: <109711.c762689755@nixpkgs.nixlore.dev>
In-Reply-To: <109711@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#issuecomment-762689755
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I took a quick look over this and left a few notes. I'll need to dig deeper into this.
> 
> Have you been running this in a real environment at all, or just playing around with it? I've been wanting to spend some time packaging a `laravel` app for NixOS so I'm very interested in this PR.

Yes, I've been using this in my staging environment for some days now and it runs fine. The only issue is the bootstrap/cache folder being symlinked throwing errors, so I've left that out for now.
