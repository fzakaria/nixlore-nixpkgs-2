From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: Requires shares to be mounted
Date: Sat, 31 Oct 2020 02:54:31 +0000
Message-ID: <99065.c719873345@nixpkgs.nixlore.dev>
In-Reply-To: <99065@nixpkgs.nixlore.dev>
References: <99065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99065#issuecomment-719873345
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's something we'd want to put in every module, but I think it would be nice to have for services which are mostly meant for storing [large amounts of] data. For example, I copied this from the postgresql module which has had this for 8 years, since https://github.com/NixOS/nixpkgs/commit/2326c6da2bd80e6d66846dd814ebb6449469e0c6.
