From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libxcrypt: Remaining changes
Date: Mon, 10 Oct 2022 14:16:43 +0000
Message-ID: <195271.c1273385854@nixpkgs.nixlore.dev>
In-Reply-To: <195271@nixpkgs.nixlore.dev>
References: <195271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195271#issuecomment-1273385854
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also warn earlier at eval-time if users set `users.users.<name>.hashedPassword`, in,
https://github.com/NixOS/nixpkgs/blob/9771e3bce8f57bbca0b20a38deb23a1b7bcb3e20/nixos/modules/config/users-groups.nix#L690-L719
