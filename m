From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 25 Oct 2023 05:57:28 +0000
Message-ID: <216245.c1778565287@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1778565287
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @fufexan I think the package needs to be updated to have the latest changes for the PAM module. Because I notice since [this commit](https://github.com/NixOS/nixpkgs/commit/7c9cc5a6e5d38010801741ac830a3f8fd667a7a0) (at least from what I can tell), it makes the computer no longer be able to properly restart (it oddly seems to make the machine sleep instead of restart).
