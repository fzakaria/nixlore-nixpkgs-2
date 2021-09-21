From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Tue, 21 Sep 2021 07:37:30 +0000
Message-ID: <123896.c923719859@nixpkgs.nixlore.dev>
In-Reply-To: <123896@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#issuecomment-923719859
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, fixed the conflict in `pantalaimon/default.nix` and `all-tests.nix` and updated mjolnir to the latest release https://github.com/matrix-org/mjolnir/releases/tag/v1.1.20. This release also contains the patch to set an exit-code when encountering an error.

https://github.com/matrix-org/mjolnir/releases/tag/v0.1.19 was released in the meantime.

I've run the mjolnir tests and they succeed.

-----------------

@jezcope: I will try to add multiple instances of mjolnir (like the pantalaimon instances).
