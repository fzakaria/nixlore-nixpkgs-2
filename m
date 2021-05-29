From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Sat, 29 May 2021 18:34:35 +0000
Message-ID: <123896.r671764850@nixpkgs.nixlore.dev>
In-Reply-To: <123896@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#pullrequestreview-671764850
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it would be good to add a module test. I worked on creating a pantalaimon module last night (forgot to search for existing ones :facepalm:) and added the following test:

https://github.com/sumnerevans/nixpkgs/blob/3a54b693f8078755afbf54305e26a2bd18e9fbc8/nixos/tests/matrix/pantalaimon.nix

Also, I really think it would be good to add a new category under `modules/services` for `matrix`. I have a feeling that we will be seeing a lot more matrix-related modules soon.
